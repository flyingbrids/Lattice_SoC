# =============================================================================
# >>>>>>>>>>>>>>>>>>>>>>>>> COPYRIGHT NOTICE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
# -----------------------------------------------------------------------------
#   Copyright (c) 2019 by Lattice Semiconductor Corporation
#   ALL RIGHTS RESERVED
# -----------------------------------------------------------------------------
#
#   Permission:
#
#      Lattice SG Pte. Ltd. grants permission to use this code
#      pursuant to the terms of the Lattice Reference Design License Agreement.
#
#
#   Disclaimer:
#
#      This VHDL or Verilog source code is intended as a design reference
#      which illustrates how these types of functions can be implemented.
#      It is the user's responsibility to verify their design for
#      consistency and functionality through the use of formal
#      verification methods.  Lattice provides no warranty
#      regarding the use or functionality of this code.
#
# ------------------------------------------------------------------------------
#
#                  Lattice SG Pte. Ltd.
#                  101 Thomson Road, United Square #07-02
#                  Singapore 307591
#
#
#                  TEL: 1-800-Lattice (USA and Canada)
#                       +65-6631-2000 (Singapore)
#                       +1-503-268-8001 (other locations)
#
#                  web: http://www.latticesemi.com/
#                  email: techsupport@latticesemi.com
#
# ------------------------------------------------------------------------------
#
# ==============================================================================
#                         FILE DETAILS
# Project               : iCE40UP
# File                  : plugin.py
# Title                 :
# Dependencies          : 1.
#                       : 2.
# Description           :
# ==============================================================================
#                        REVISION HISTORY
# Version               : 1.0.0
# Author(s)             :
# Mod. Date             :
# Changes Made          : Initial release.
# ==============================================================================

# ------------------------------------------------------------------------------
# External Functions
# ------------------------------------------------------------------------------

def ext_check_baud_rate(sys_clock_freq, desired_baud_rate, baud_rate_type):
    prescaler = (1000000.0 * sys_clock_freq) / desired_baud_rate
    if (prescaler > 65535):
        PluginUtil.post_error("UART %s Baud Rate cannot be achieved with that System Clock Frequency." % baud_rate_type)
        return 0
    elif (prescaler < 16):
        PluginUtil.post_error("UART %s Baud Rate must be at least 1/16th of System Clock Frequency." % baud_rate_type)
        return 0
    else:
        return 1

# ==============================================================================
# plugin.py
# ==============================================================================