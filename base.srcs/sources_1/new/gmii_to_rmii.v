`timescale 1ns / 1ps

module gmii_to_rmii (
    // 50MHz Reference Clock
    input  wire       Clk,          
    
    // Speed Setting (1=100M, 0=10M) - Default to 1 if floating
    input  wire       aSpeedIs100,  
    
    // RMII Interface (PHY side)
    input  wire       aPhyCrsDv,    
    input  wire [1:0] cPhyRxd,      
    input  wire       cPhyRxEr,     
    output reg  [1:0] cPhyTxd,      
    output reg        cPhyTxEn,     

    // GMII/MII Interface (Zynq MAC side)
    // Using DONT_TOUCH to ensure interface width is preserved
    (* DONT_TOUCH = "TRUE" *) input  wire [7:0] cMacTxd,
    (* DONT_TOUCH = "TRUE" *) input  wire       cMacTxEn,
    (* DONT_TOUCH = "TRUE" *) input  wire       cMacTxEr,
    (* DONT_TOUCH = "TRUE" *) output reg  [7:0] cMacRxd,
    (* DONT_TOUCH = "TRUE" *) output reg        cMacRxDv,
    (* DONT_TOUCH = "TRUE" *) output reg        cMacRxEr,
    (* DONT_TOUCH = "TRUE" *) output wire       cMacCrs,  
    (* DONT_TOUCH = "TRUE" *) output wire       cMacCol,  
    (* DONT_TOUCH = "TRUE" *) output wire       cMacTxClk,
    (* DONT_TOUCH = "TRUE" *) output wire       cMacRxClk
);

    // =========================================================================
    // 1. Internal Power-On Reset (POR) Generation
    // =========================================================================
    // The reference code expects an async reset. We generate one internally.
    reg [4:0] por_counter = 0;
    reg       rstn_async  = 0;

    always @(posedge Clk) begin
        if (por_counter < 5'h1F) begin
            por_counter <= por_counter + 1;
            rstn_async  <= 1'b0;
        end else begin
            rstn_async  <= 1'b1; // Release reset after startup
        end
    end

    // =========================================================================
    // 2. State & Signal Definitions (From Reference Code)
    // =========================================================================
    // We treat 'aSpeedIs100' as the mode select.
    // If unconnected/floating, we assume 100Mbps (high).
    wire mode_speed = 1'b1; // Hardcoded or use aSpeedIs100

    reg       rstn = 1'b0;
    reg [7:0] rstn_shift = 0;
    reg       mode_speed_r = 1'b0;
    reg       action = 1'b0;
    reg [3:0] cnt_action = 4'h0;
    
    // RX Pipeline
    reg       rmii_crsdv_r = 1'b0;
    reg       rmii_rxer_r  = 1'b0;
    reg [1:0] rmii_rxd_r   = 2'h0;
    reg       rmii_rxer_rr = 1'b0;
    reg [1:0] rmii_rxd_rr  = 2'h0;
    
    // RX State Machine
    reg       rx_busy = 1'b0;
    reg       rx_crs  = 1'b0;
    reg       rx_ena  = 1'b0;
    reg       rx_err  = 1'b0;
    reg [3:0] rx_data = 4'h0;
    
    // RX Output Registers
    reg       rx_ena_r  = 1'b0;
    reg       rx_err_r  = 1'b0;
    reg [3:0] rx_data_r = 4'h0;
    
    // TX Pipeline
    reg       rmii_txen_int = 1'b0;
    reg [1:0] rmii_txd_int  = 2'h0;
    reg [1:0] rmii_txd_r    = 2'h0;
    
    // Internal Clock Registers
    reg mac_mii_txc_reg = 0;
    reg mac_mii_rxc_reg = 0;

    // =========================================================================
    // 3. Reset Synchronization
    // =========================================================================
    always @ (posedge Clk or negedge rstn_async) begin
        if(!rstn_async) begin
            {rstn, rstn_shift} <= 0;
            mode_speed_r <= 1'b0;
        end else begin
            // If speed changes, trigger reset
            if(mode_speed_r ^ mode_speed) begin
                {rstn, rstn_shift} <= 0;
            end else begin
                {rstn, rstn_shift} <= {rstn_shift, 1'b1};
            end
            mode_speed_r <= mode_speed;
        end
    end

    // =========================================================================
    // 4. Action Generator (Clock Divider Logic)
    // =========================================================================
    // Generates the enable signal for 25MHz operations
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            action <= 1'b0;
            cnt_action <= 4'h0;
        end else begin
            action <= (cnt_action == 4'h0);
            // If 10M mode (mode_speed=0), count to 9. If 100M, count 0-1.
            cnt_action <= (cnt_action < 4'h9 && ~mode_speed_r) ? cnt_action + 4'h1 : 4'h0;
        end
    end

    // =========================================================================
    // 5. RX Logic (Latch -> Parse -> Output)
    // =========================================================================
    
    // Stage 1: Latch raw inputs
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            rmii_crsdv_r <= 1'b0;
            rmii_rxer_r  <= 1'b0;
            rmii_rxd_r   <= 2'h0;
        end else begin
            rmii_crsdv_r <= aPhyCrsDv;
            rmii_rxer_r  <= cPhyRxEr;
            rmii_rxd_r   <= cPhyRxd;
        end
    end

    // Stage 2: Delayed latch (for dibit reassembly)
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            rmii_rxer_rr <= 1'b0;
            rmii_rxd_rr  <= 2'h0;
        end else begin
            if(action) begin
                rmii_rxer_rr <= rmii_rxer_r;
                rmii_rxd_rr  <= rmii_rxd_r;
            end
        end 
    end

    // Stage 3: Parsing (Dibit -> Nibble)
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            rx_busy <= 1'b0;
            rx_crs  <= 1'b0;
            rx_ena  <= 1'b0;
            rx_err  <= 1'b0;
            rx_data <= 4'h0;
        end else begin
            if(action) begin
                if(rx_busy) begin
                    if(rx_ena) begin
                        rx_crs  <= rmii_crsdv_r;
                        rx_ena  <= 1'b0;
                        rx_err  <= 1'b0;
                        rx_data <= 4'h0;
                    end else if(rmii_crsdv_r) begin
                        rx_ena  <= 1'b1;
                        rx_err  <= rmii_rxer_r | rmii_rxer_rr;
                        // Assemble Nibble: {Upper, Lower}
                        rx_data <= {rmii_rxd_r, rmii_rxd_rr};
                    end else begin
                        rx_busy <= 1'b0;
                        rx_ena  <= 1'b0;
                        rx_err  <= 1'b0;
                        rx_data <= 4'h0;
                    end
                end else begin
                    if(rmii_crsdv_r) begin
                        // Check for Preamble / Carrier
                        if(rmii_rxd_rr==2'h0 || rmii_rxd_r==2'h0) begin
                            rx_crs  <= (rmii_rxd_rr==2'h0);
                            rx_ena  <= 1'b0;
                            rx_err  <= 1'b0;
                            rx_data <= 4'h0;
                        end else begin
                            rx_busy <= 1'b1;
                            rx_ena  <= 1'b1;
                            rx_err  <= rmii_rxer_r | rmii_rxer_rr | (rmii_rxd_rr==2'b10);
                            rx_data <= {rmii_rxd_r, rmii_rxd_rr};
                        end
                    end else begin
                        rx_crs  <= 1'b0;
                        rx_ena  <= 1'b0;
                        rx_err  <= 1'b0;
                        rx_data <= 4'h0;
                    end
                end
            end
        end
    end

    // Stage 4: Output Latch (to MAC)
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            rx_ena_r  <= 1'b0;
            rx_err_r  <= 1'b0;
            rx_data_r <= 4'h0;
        end else begin
            if(action) begin
                rx_ena_r  <= rx_ena;
                rx_err_r  <= rx_err;
                rx_data_r <= rx_data;
            end
        end
    end

    // =========================================================================
    // 6. Clock Generation (RX & TX)
    // =========================================================================
    
    // Toggle internal clocks based on 'action' (25MHz gen)
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            mac_mii_rxc_reg <= 1'b0;
            mac_mii_txc_reg <= 1'b0;
        end else begin
            if(action) begin
                mac_mii_rxc_reg <= ~mac_mii_rxc_reg;
                mac_mii_txc_reg <= ~mac_mii_txc_reg;
            end
        end
    end

    // CRITICAL FOR ZYNQ: Buffer the generated clocks
    BUFG TxClk_bufg (.I(mac_mii_txc_reg), .O(cMacTxClk));
    BUFG RxClk_bufg (.I(mac_mii_rxc_reg), .O(cMacRxClk));

    // =========================================================================
    // 7. Data Output to MAC
    // =========================================================================
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            cMacRxDv <= 1'b0;
            cMacRxEr <= 1'b0;
            cMacRxd  <= 8'h00;
        end else begin
            if(action) begin
                if(mac_mii_rxc_reg) begin
                    if(rx_ena) begin
                        cMacRxDv <= 1'b1;
                        cMacRxEr <= rx_err;
                        cMacRxd  <= {4'b0000, rx_data}; // Pad to 8-bit
                    end else if(rx_ena_r) begin
                        cMacRxDv <= 1'b1;
                        cMacRxEr <= rx_err_r;
                        cMacRxd  <= {4'b0000, rx_data_r};
                    end else begin
                        cMacRxDv <= 1'b0;
                        cMacRxEr <= 1'b0;
                        cMacRxd  <= 8'h00;
                    end
                end
            end
        end
    end

    // Carrier Sense Logic
    assign cMacCrs = rx_crs;
    
    // Collision Logic (Required by Zynq, missing in ref)
    // COL is active if Transmitting AND Carrier is detected (Half Duplex behavior)
    assign cMacCol = cMacTxEn & rx_crs;

    // =========================================================================
    // 8. TX Path (MAC -> RMII)
    // =========================================================================
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            rmii_txen_int <= 1'b0;
            {rmii_txd_r, rmii_txd_int} <= 4'h0;
        end else begin
            if(action) begin
                if(~mac_mii_txc_reg) begin
                    // Clock Low: Hold current data
                    rmii_txd_int <= rmii_txd_r;
                end else if(cMacTxEn) begin
                    // Clock High: Latch new data from MAC
                    rmii_txen_int <= 1'b1;
                    // Reference logic: Check for Error propagation, else take data
                    // Map 8-bit MAC input to 4-bit internal
                    {rmii_txd_r, rmii_txd_int} <= cMacTxEr ? 4'b1010 : cMacTxd[3:0];
                end else begin
                    rmii_txen_int <= 1'b0;
                    {rmii_txd_r, rmii_txd_int} <= 4'h0;
                end
            end
        end
    end

    // Output Registers to PHY
    always @ (posedge Clk or negedge rstn) begin
        if(~rstn) begin
            cPhyTxEn <= 1'b0;
            cPhyTxd  <= 2'h0;
        end else begin
            cPhyTxEn <= rmii_txen_int;
            cPhyTxd  <= rmii_txd_int;
        end
    end

endmodule