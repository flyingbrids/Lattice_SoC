# Primary 18 MHz external clock on pin J11 (LVCMOS18H) driving PLL reference.
# Radiant postsyn automatically derives the PLL generated clocks from osc_clk (54 MHz CLKOP, 18 MHz CLKOS/apb_clk).
create_clock -name {osc_clk} -period 55.556 [get_ports osc_clk]

set_clock_uncertainty 0.25 [get_clocks osc_clk]
