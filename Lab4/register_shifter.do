view wave
add wave *

# Clock: 20 ns period, 50% duty cycle
force -freeze clk 0 0 ns, 1 10 ns -repeat 20 ns

# Initial reset
force reset 1
run 10 ns
force reset 0



# din = 7 (0111)
force sel "00"
force din "0111"
run 20 ns


# din = 6 (0110)
force sel "00"
force din "0110"
run 20 ns

# din = 5 (0101)
force sel "00"
force din "0101"
run 20 ns


# din = 4 (0100)
force sel "11"
force din "0100"
run 20 ns


# din = 3 (0011)
force sel "00"
force din "0011"
run 20 ns


# din = 1 (0001)
force sel "01"
force din "0001"
run 20 ns


# din = 0 (0000)
force sel "10"
force din "0000"
run 20 ns



force reset 1
run 20 ns
force reset 0
run 10 ns



# din = 9 (1001)
force sel "11"
force din "1001"
run 20 ns


# din = 10 (1010)
force sel "00"
force din "1010"
run 20 ns


# din = 11 (1011)
force sel "01"
force din "1011"
run 20 ns


# din = 12 (1100)
force sel "10"
force din "1100"
run 20 ns


# din = 13 (1101)
force sel "11"
force din "1101"
run 20 ns


# din = 14 (1110)
force sel "00"
force din "1110"
run 20 ns


# din = 15 (1111)
force sel "01"
force din "1111"
run 20 ns


run 50 ns
wave zoom full
