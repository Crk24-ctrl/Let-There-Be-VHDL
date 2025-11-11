

add wave in1
add wave in2
add wave answer
add wave overflow


force in1 "0001" 0
force in2 "0010" 0
run 20


force in1 "1001" 25
force in2 "0001" 25
run 20


force in1 "0101" 50
force in2 "1101" 50
run 20


force in1 "0111" 75
force in2 "1010" 75
run 20

force in1 "0111" 100
force in2 "0001" 100
run 20


force in1 "0111" 125
force in2 "1110" 125
run 20


force in1 "1111" 150
force in2 "0001" 150
run 20


force in1 "1001" 175
force in2 "1100" 175
run 20


force in1 "0111" 200
force in2 "0101" 200
run 20


force in1 "1111" 225
force in2 "1100" 225
run 20


force in1 "0000" 250
force in2 "0101" 250
run 20


force in1 "0000" 275
force in2 "1101" 275
run 20


force in1 "1011" 300
force in2 "0000" 300
run 20


force in1 "0110" 325
force in2 "0101" 325
run 20


force in1 "1001" 350
force in2 "0110" 350
run 20


wave zoom full
