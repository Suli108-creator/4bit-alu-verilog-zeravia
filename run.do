quit -sim
vlib work
vmap work work
vlog alu_4bit.v
vlog tb_alu_4bit.v
vsim -voptargs="+acc" work.tb_alu_4bit
add wave -position insertpoint sim:/tb_alu_4bit/*
add wave -position insertpoint sim:/tb_alu_4bit/uut/*
run -all
wave zoom full