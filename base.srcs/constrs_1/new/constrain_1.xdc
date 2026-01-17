# Reference Clock (50 MHz Input from Board)
set_property -dict {PACKAGE_PIN H16 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports EthRmiiRefClk]

# RX Signals (Input from PHY)
set_property -dict {PACKAGE_PIN J20 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports {EthRmiiRxd[0]}]
set_property -dict {PACKAGE_PIN H20 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports {EthRmiiRxd[1]}]
set_property -dict {PACKAGE_PIN N15 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports EthRmiiCrsDv]
set_property -dict {PACKAGE_PIN L14 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports EthRmiiRxEr]

# TX Signals (Output to PHY)
set_property -dict {PACKAGE_PIN K14 IOSTANDARD LVCMOS33 SLEW FAST DRIVE 8} [get_ports {EthRmiiTxd[0]}]
set_property -dict {PACKAGE_PIN J14 IOSTANDARD LVCMOS33 SLEW FAST DRIVE 8} [get_ports {EthRmiiTxd[1]}]
set_property -dict {PACKAGE_PIN G15 IOSTANDARD LVCMOS33 SLEW FAST DRIVE 8} [get_ports EthRmiiTxEn]

# Management Signals (MDIO)
set_property -dict {PACKAGE_PIN M15 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports EthRmiiMdc]
set_property -dict {PACKAGE_PIN M14 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports EthRmiiMdio]

# Interrupt (Active Low)
set_property -dict {PACKAGE_PIN L15 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports EthIrq_n]

# Reset signal (?)
set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 8} [get_ports system_reset_n]

# Primary Clock (50 MHz)
set EthRmiiRefClkPeriod 20.000
create_clock -name EthRmiiRefClk -period $EthRmiiRefClkPeriod [get_ports EthRmiiRefClk]
set_input_jitter EthRmiiRefClk 0.350

# TX Clock Constraint
#create_generated_clock -name EthRmiiTxClk \
#    -source [get_pins -hierarchical -filter {NAME =~ *cTxClk_reg*/C}] \
#    -divide_by 2 \
#    [get_pins -hierarchical -filter {NAME =~ *cTxClk_reg*/Q}]

# RX Clock Constraint
#create_generated_clock -name EthRmiiRxClk \
#    -source [get_pins -hierarchical -filter {NAME =~ *cRxClk_reg*/C}] \
#    -divide_by 2 \
#    [get_pins -hierarchical -filter {NAME =~ *cRxClk_reg*/Q}]

# RX Input Delays
set_input_delay -max 16.36 -clock EthRmiiRefClk [get_ports "EthRmiiRxd* EthRmiiCrsDv EthRmiiRxEr"]
set_input_delay -min 2.66  -clock EthRmiiRefClk [get_ports "EthRmiiRxd* EthRmiiCrsDv EthRmiiRxEr"]

# TX Output Delays
set_output_delay -max [expr $EthRmiiRefClkPeriod - 12] -clock EthRmiiRefClk [get_ports EthRmiiTx*]
set_output_delay -min -2.5 -clock EthRmiiRefClk [get_ports EthRmiiTx*]

# Force TX Registers into IOB (Critical for timing stability)
set_property IOB TRUE [get_ports "EthRmiiTx*"]

set_property BITSTREAM.STARTUP.DONE_CYCLE 6 [current_design]
set_property BITSTREAM.STARTUP.GWE_CYCLE 4 [current_design]
set_property BITSTREAM.CONFIG.UNUSEDPIN PULLNONE [current_design]