vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_vip_v1_1_22
vlib modelsim_lib/msim/processing_system7_vip_v1_0_24
vlib modelsim_lib/msim/xil_defaultlib

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_22 modelsim_lib/msim/axi_vip_v1_1_22
vmap processing_system7_vip_v1_0_24 modelsim_lib/msim/processing_system7_vip_v1_0_24
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xilinx_vip -64 -incr -mfcu  -sv -L axi_vip_v1_1_22 -L processing_system7_vip_v1_0_24 -L xilinx_vip "+incdir+/home/gvl610/Xilinx/2025.2/data/xilinx_vip/include" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/home/gvl610/Xilinx/2025.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work axi_infrastructure_v1_1_0 -64 -incr -mfcu  "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/gvl610/Xilinx/2025.2/data/xilinx_vip/include" \
"../../../../base.gen/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_22 -64 -incr -mfcu  -sv -L axi_vip_v1_1_22 -L processing_system7_vip_v1_0_24 -L xilinx_vip "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/gvl610/Xilinx/2025.2/data/xilinx_vip/include" \
"../../../../base.gen/sources_1/bd/design_1/ipshared/b16a/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_24 -64 -incr -mfcu  -sv -L axi_vip_v1_1_22 -L processing_system7_vip_v1_0_24 -L xilinx_vip "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/gvl610/Xilinx/2025.2/data/xilinx_vip/include" \
"../../../../base.gen/sources_1/bd/design_1/ipshared/9a25/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/gvl610/Xilinx/2025.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/sim/design_1_processing_system7_0_0.v" \

vcom -work xil_defaultlib -64 -93  \
"../../../bd/design_1/ip/design_1_util_ds_buf_0_0/util_ds_buf.vhd" \
"../../../bd/design_1/ip/design_1_util_ds_buf_0_0/sim/design_1_util_ds_buf_0_0.vhd" \
"../../../bd/design_1/ip/design_1_util_ds_buf_1_0/sim/design_1_util_ds_buf_1_0.vhd" \

vlog -work xil_defaultlib -64 -incr -mfcu  "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../base.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../Xilinx/2025.2/data/rsb/busdef" "+incdir+/home/gvl610/Xilinx/2025.2/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_gmii_to_rmii_1_0/sim/design_1_gmii_to_rmii_1_0.v" \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

