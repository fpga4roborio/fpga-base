`timescale 1ns / 1ps

module gmii_to_rmii (
    // RMII Reference Clock (50 MHz)
    input  wire       Clk,
    
    // Control / Configuration
    input  wire       aSpeedIs100,  // 1 = 100 Mbps, 0 = 10 Mbps (tie to 1 if unknown)
    
    // RMII Interface (To External PHY)
    input  wire       aPhyCrsDv,    // CRS_DV from PHY
    input  wire [1:0] cPhyRxd,      // RX Data from PHY
    input  wire       cPhyRxEr,     // RX Error from PHY
    output reg  [1:0] cPhyTxd,      // TX Data to PHY
    output reg        cPhyTxEn,     // TX Enable to PHY

    // GMII/MII Interface (To Zynq MAC)
    // Force Vivado to keep these 8-bit, even if unused
    (* DONT_TOUCH = "TRUE" *) input  wire [7:0] cMacTxd,
    (* DONT_TOUCH = "TRUE" *) input  wire       cMacTxEn,
    (* DONT_TOUCH = "TRUE" *) input  wire       cMacTxEr,
    (* DONT_TOUCH = "TRUE" *) output reg  [7:0] cMacRxd,
    (* DONT_TOUCH = "TRUE" *) output reg        cMacRxDv,
    (* DONT_TOUCH = "TRUE" *) output reg        cMacRxEr,
    (* DONT_TOUCH = "TRUE" *) output wire       cMacCrs,
    (* DONT_TOUCH = "TRUE" *) output reg        cMacCol,
    (* DONT_TOUCH = "TRUE" *) output wire       cMacTxClk,
    (* DONT_TOUCH = "TRUE" *) output wire       cMacRxClk     
);

    // -------------------------------------------------------------------------
    // 1. Clock Generation with BUFG (Fixes Schematic Mismatch)
    // -------------------------------------------------------------------------
    reg [3:0] clk_div_counter = 0;
    reg       mac_clk_int     = 0;
    reg       rmii_cycle_low  = 0; 

    // Internal clock generation logic
    always @(posedge Clk) begin
        if (aSpeedIs100) begin
            // 100 Mbps: Divide by 2 (25 MHz)
            if (clk_div_counter >= 1) clk_div_counter <= 0;
            else clk_div_counter <= clk_div_counter + 1;
            
            mac_clk_int <= ~mac_clk_int;
            rmii_cycle_low <= ~mac_clk_int; 
        end else begin
            // 10 Mbps: Divide by 20 (2.5 MHz)
            if (clk_div_counter >= 9) begin
                clk_div_counter <= 0;
                mac_clk_int <= ~mac_clk_int;
            end else begin
                clk_div_counter <= clk_div_counter + 1;
            end
            rmii_cycle_low <= ~mac_clk_int; 
        end
    end

    // CRITICAL FIX: Instantiate BUFG for the clocks going to the MAC
    // The original working schematic used BUFG here. Driving clocks directly 
    // from registers/LUTs can cause timing failures on the interface.
    BUFG TxClk_bufg (.I(mac_clk_int), .O(cMacTxClk));
    BUFG RxClk_bufg (.I(mac_clk_int), .O(cMacRxClk));

    // -------------------------------------------------------------------------
    // 2. Transmit Path (GMII -> RMII)
    // -------------------------------------------------------------------------
    always @(posedge Clk) begin
        if (rmii_cycle_low) begin
            // Lower dibit
            cPhyTxd  <= cMacTxd[1:0];
            cPhyTxEn <= cMacTxEn;
        end else begin
            // Upper dibit
            cPhyTxd  <= cMacTxd[3:2];
            cPhyTxEn <= cMacTxEn;
        end
    end

    // -------------------------------------------------------------------------
    // 3. Receive Path (RMII -> GMII)
    // -------------------------------------------------------------------------
    reg [1:0] rxd_lower_latched;
    reg       crs_dv_latched;
    reg       rx_er_latched;

    always @(posedge Clk) begin
        if (rmii_cycle_low) begin
            rxd_lower_latched <= cPhyRxd;
            crs_dv_latched    <= aPhyCrsDv;
            rx_er_latched     <= cPhyRxEr;
        end else begin
            // CRITICAL FIX: Pad upper 4 bits with zeros. 
            // Zynq expects 8 bits; leaving [7:4] undefined causes errors.
            cMacRxd   <= {4'b0000, cPhyRxd, rxd_lower_latched}; 
            
            cMacRxDv  <= aPhyCrsDv & crs_dv_latched; 
            cMacRxEr  <= cPhyRxEr | rx_er_latched; 
        end
    end

    // -------------------------------------------------------------------------
    // 4. Control Signals
    // -------------------------------------------------------------------------
    // CRITICAL FIX: Connect Carrier Sense.
    // In RMII, CRS_DV acts as Carrier Sense.
    assign cMacCrs = aPhyCrsDv;

    always @(posedge Clk) begin
        cMacCol <= (cMacTxEn & aPhyCrsDv);
    end

endmodule