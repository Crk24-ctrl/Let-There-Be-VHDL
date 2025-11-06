# add all the signals to the wave window
add wave *
# setup some input values and run the simulator
force clk 1 0ns, 0 10ns -repeat 20ns
run 40ns
force reset 0
force din 0000
force sel 00
run 20ns

force din 0010
force sel 00
run 20ns

force din 1010
force sel 00
run 20ns

force din 1110
force sel 00
run 20ns

force sel 00
run 1ns
force sel 01
run 1ns
force sel 10
run 1ns
force sel 11
run 1ns
