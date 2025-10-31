add wave in1
add wave in2
add wave answer
add wave overflow

# Test 1: (+3) + (+2) = +5 (00011 + 00010)
force in1 0011
force in2 0010
run 5ns


# Test 2: (-3) + (-2) = -5 (1011 + 1010)
force in1 1011
force in2 1010
run 5ns

# Test 3: (+5) + (-2) = +3 (0101 + 1010)
force in1 0101
force in2 1010
run 5ns

# Test 4: (-6) + (+2) = -4 (1110 + 0010)
force in1 1110
force in2 0010
run 5ns

# Test 5: (+7) + (+1) = overflow (0111 + 0001)
force in1 0111
force in2 0001
run 5ns

# Test 6: (-7) + (-1) = overflow (1111 + 1001)
force in1 1111
force in2 1001
run 5ns

view wave
view signals
View -expandedtime Deltas
View -expandedtime ExpandCursor
wave zoom full
