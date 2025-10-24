
add wave in1
add wave in2
add wave answer
add wave overflow

# try a few cases (time in ns)
# (+7) + (+1) = should overflow (0 111 + 0 001)
force in1 "0111" 0
force in2 "0001" 0
run 20

# (+3) + (-2) = +1 (0 011 + 1 010)
force in1 "0011" 25
force in2 "1010" 25
run 20

# (-4) + (-3) = -7 (1 100 + 1 011)
force in1 "1100" 50
force in2 "1011" 50
run 20

# (+4) + (-4) = 0 (avoid -0) (0 100 + 1 100)
force in1 "0100" 75
force in2 "1100" 75
run 20
