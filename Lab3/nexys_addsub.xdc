## ============================================================
##  Nexys A7-100T Pin Constraints for Lab 3 (4-bit Sign-Magnitude Adder)
##  Inputs:  in1[3:0], in2[3:0] → SW0–SW7
##  Outputs: answer[3:0], overflow → LED0–LED4
## ============================================================

## -------- Switches → Inputs --------
set_property -dict { PACKAGE_PIN J15 IOSTANDARD LVCMOS33 } [get_ports { in1[0] }] ; # SW0
set_property -dict { PACKAGE_PIN L16 IOSTANDARD LVCMOS33 } [get_ports { in1[1] }] ; # SW1
set_property -dict { PACKAGE_PIN M13 IOSTANDARD LVCMOS33 } [get_ports { in1[2] }] ; # SW2
set_property -dict { PACKAGE_PIN R15 IOSTANDARD LVCMOS33 } [get_ports { in1[3] }] ; # SW3

set_property -dict { PACKAGE_PIN R17 IOSTANDARD LVCMOS33 } [get_ports { in2[0] }] ; # SW4
set_property -dict { PACKAGE_PIN T18 IOSTANDARD LVCMOS33 } [get_ports { in2[1] }] ; # SW5
set_property -dict { PACKAGE_PIN U17 IOSTANDARD LVCMOS33 } [get_ports { in2[2] }] ; # SW6
set_property -dict { PACKAGE_PIN U18 IOSTANDARD LVCMOS33 } [get_ports { in2[3] }] ; # SW7


## -------- LEDs → Outputs --------
set_property -dict { PACKAGE_PIN H17 IOSTANDARD LVCMOS33 } [get_ports { answer[0] }] ; # LED0
set_property -dict { PACKAGE_PIN K15 IOSTANDARD LVCMOS33 } [get_ports { answer[1] }] ; # LED1
set_property -dict { PACKAGE_PIN J13 IOSTANDARD LVCMOS33 } [get_ports { answer[2] }] ; # LED2
set_property -dict { PACKAGE_PIN N14 IOSTANDARD LVCMOS33 } [get_ports { answer[3] }] ; # LED3
set_property -dict { PACKAGE_PIN R18 IOSTANDARD LVCMOS33 } [get_ports { overflow }]   ; # LED4


## -------- Optional Board Voltage Properties --------
## (quiet CFGBVS-1 / CONFIG_VOLTAGE warnings)
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
## ============================================================

