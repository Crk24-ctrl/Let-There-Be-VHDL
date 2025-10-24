# add_sub_sig.do

add wave in1
add wave in2
add wave answer
add wave overflow

# same test set as variables version for apples-to-apples
force in1 "0111" 0
force in2 "0001" 0
run 20

force in1 "0011" 25
force in2 "1010" 25
run 20

force in1 "1100" 50
force in2 "1011" 50
run 20

force in1 "0100" 75
force in2 "1100" 75
run 20
