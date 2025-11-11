
view wave
add wave *


force reset 1
force clk 0
force sel "00"
force din 0000
run 30 ns
force reset 0


force -freeze clk 0 0 ns, 1 10 ns -repeat 20 ns


force din 0000
run 120 ns  ;# ensures R no longer contains "1000"


force din 0010 ; run 20 ns
force din 0101 ; run 20 ns
force din 0110 ; run 20 ns
force din 1010 ; run 20 ns   ;
force din 1111 ; run 20 ns   ;
force din 0011 ; run 40 ns   ;


force din 0001 ; run 20 ns
force din 0010 ; run 20 ns
force din 0100 ; run 20 ns
force din 1000 ; run 20 ns



echo "---- Testing SEL switching ----"
force sel "00" ; run 10 ns  ;
force sel "01" ; run 10 ns  ;
force sel "10" ; run 10 ns  ;
force sel "11" ; run 10 ns  ;
force sel "00" ; run 10 ns
force sel "01" ; run 10 ns
force sel "10" ; run 10 ns
force sel "11" ; run 10 ns


force reset 1 ; run 30 ns
force reset 0
force din 1111 ; run 120 ns   ;
force din 1100 ; run 20 ns
force din 1000 ; run 20 ns
force din 0011 ; run 20 ns
force din 0000 ; run 40 ns    ;

echo "---- Testing SEL switching during MIN test ----"
force sel "00" ; run 10 ns
force sel "01" ; run 10 ns
force sel "10" ; run 10 ns
force sel "11" ; run 10 ns
force sel "00" ; run 10 ns
force sel "01" ; run 10 ns
force sel "10" ; run 10 ns
force sel "11" ; run 10 ns


run 50 ns
wave zoom full
