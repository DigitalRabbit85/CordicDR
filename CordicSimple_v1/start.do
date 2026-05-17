#Directory
set dir_prj {D:\Sources\Altera\CordicDR\CordicSimple_v1}

#Compile
vlog -sv $dir_prj/CordicSimple_v1.sv
vlog -sv $dir_prj/tb_cordicsimple_v1.sv

#Simulate
#vsim -novopt work.tb_cordicsimple_v1
vsim -voptargs="+acc" -suppress 12110 -novopt work.tb_cordicsimple_v1
add wave -noupdate -radix hexadecimal /tb_cordicsimple_v1/CordicSimple_v1/clk
add wave -noupdate -format Analog-Step -height 74 -max 32755 -min -32761 -radix decimal /tb_cordicsimple_v1/CordicSimple_v1/X
add wave -noupdate -format Analog-Step -height 74 -max 32692 -min -32694 -radix decimal /tb_cordicsimple_v1/CordicSimple_v1/Y
add wave -noupdate -radix hexadecimal /tb_cordicsimple_v1/CordicSimple_v1/on
add wave -noupdate -radix hexadecimal /tb_cordicsimple_v1/CordicSimple_v1/step
add wave -noupdate -radix hexadecimal /tb_cordicsimple_v1/CordicSimple_v1/level
add wave -noupdate -format Analog-Step -height 74 -max 4209068350 -radix hexadecimal /tb_cordicsimple_v1/CordicSimple_v1/acc
add wave -noupdate -radix hexadecimal /tb_cordicsimple_v1/CordicSimple_v1/quad
add wave -noupdate -group {tb_cordicsimple_v1} -radix hexadecimal /tb_cordicsimple_v1/*
add wave -noupdate -group {CordicSimple_v1} -radix hexadecimal /tb_cordicsimple_v1/CordicSimple_v1/*

#Run Simulation
run -all