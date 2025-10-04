transcript on
quietly quit -sim


vsim -voptargs=+acc work.full_adder


add wave -r sim:/full_adder/*


force -freeze sim:/full_adder/carry_in 0
force -freeze sim:/full_adder/input1   0
force -freeze sim:/full_adder/input2   0
run 10 ns

force -freeze sim:/full_adder/carry_in 0
force -freeze sim:/full_adder/input1   0
force -freeze sim:/full_adder/input2   1
run 10 ns

force -freeze sim:/full_adder/carry_in 0
force -freeze sim:/full_adder/input1   1
force -freeze sim:/full_adder/input2   0
run 10 ns

force -freeze sim:/full_adder/carry_in 0
force -freeze sim:/full_adder/input1   1
force -freeze sim:/full_adder/input2   1
run 10 ns

force -freeze sim:/full_adder/carry_in 1
force -freeze sim:/full_adder/input1   0
force -freeze sim:/full_adder/input2   0
run 10 ns

force -freeze sim:/full_adder/carry_in 1
force -freeze sim:/full_adder/input1   0
force -freeze sim:/full_adder/input2   1
run 10 ns

force -freeze sim:/full_adder/carry_in 1
force -freeze sim:/full_adder/input1   1
force -freeze sim:/full_adder/input2   0
run 10 ns

force -freeze sim:/full_adder/carry_in 1
force -freeze sim:/full_adder/input1   1
force -freeze sim:/full_adder/input2   1
run 10 ns

