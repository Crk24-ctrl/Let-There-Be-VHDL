
add wave sim:/sum_of_minterms/a
add wave sim:/sum_of_minterms/b
add wave sim:/sum_of_minterms/c
add wave sim:/sum_of_minterms/output


force a 0
force b 0
force c 0
run 2

force a 0
force b 0
force c 1
run 2

force a 0
force b 1
force c 0
run 2

force a 0
force b 1
force c 1
run 2

force a 1
force b 0
force c 0
run 2

force a 1
force b 0
force c 1
run 2

force a 1
force b 1
force c 0
run 2

force a 1
force b 1
force c 1
run 2

