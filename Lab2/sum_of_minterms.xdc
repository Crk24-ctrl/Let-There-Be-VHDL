# Vivado does not support old UCF syntax; must use XDC syntax
set_property -dict { PACKAGE_PIN J15 IOSTANDARD LVCMOS33 } [ get_ports { c } ]
set_property -dict { PACKAGE_PIN L16 IOSTANDARD LVCMOS33 } [ get_ports { b } ]
set_property -dict { PACKAGE_PIN M13 IOSTANDARD LVCMOS33 } [ get_ports { a } ]
# If your top-level output port is named "output" (as in your VHDL), use this line:
set_property -dict { PACKAGE_PIN K15 IOSTANDARD LVCMOS33 } [ get_ports { output } ]
# If your instructor expects the port to be literally named "sum_of_minterms", swap to:
# set_property -dict { PACKAGE_PIN K15 IOSTANDARD LVCMOS33 } [ get_ports { sum_of_minterms } ]
