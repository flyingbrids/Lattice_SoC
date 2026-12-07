# =============================================================================
# >>>>>>>>>>>>>>>>>>>>>>>>> COPYRIGHT NOTICE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
# -----------------------------------------------------------------------------
#   Copyright (c) 2018 by Lattice Semiconductor Corporation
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
# Project               : LIFCL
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

import re

# ------------------------------------------------------------------------------
# Internal Functions
# ------------------------------------------------------------------------------

def is_hex(string_value):
    hex_pattern = '^[0-9a-fA-F]+$'
    match = re.match(hex_pattern, string_value)

    return bool(match)

# ------------------------------------------------------------------------------
# External Functions
# ------------------------------------------------------------------------------

def ext_check_hex_value(string_value, io_lines_count, field_id):
    if (not is_hex(string_value)):
        PluginUtil.post_error(
            "ERROR  --  %s must be a hexadecimal number." %(field_id))
        return 0
    elif (int(string_value, 16) > (pow(2, io_lines_count) - 1)):
        PluginUtil.post_error(
            "ERROR  --  Number of %s digits must not be greater than "
            "Number of I/O Lines (%d)."
            %(field_id, io_lines_count))
        return 0
    else:
        return 1

def ext_get_output_bin_value(def_output_value, io_lines_count):
    if (not is_hex(def_output_value)):
        return "Invalid hexadecimal number ('%s')" %(def_output_value)
    else:
        bin_string = bin(int(def_output_value, 16))[2:].zfill(io_lines_count)
        bin_quads = [bin_string[i-3:i+1] if (i >= 3) else bin_string[:i+1] \
                        for i in range(len(bin_string) - 1, -1, -4)]
        out_value = ' '.join(reversed(bin_quads))

        return out_value

def ext_get_io_encoding(direction_def_val, io_lines_count):
    if (not is_hex(direction_def_val)):
        return "Invalid hexadecimal number ('%s')" %(direction_def_val)
    else:
        bin_string = bin(int(direction_def_val, 16))[2:].zfill(io_lines_count)
        bin_quads = [bin_string[i-3:i+1] if (i >= 3) else bin_string[:i+1] \
                        for i in range(len(bin_string) - 1, -1, -4)]
        encoding = ' '.join(reversed(bin_quads)).replace('1', 'o').replace('0', 'i')

        return encoding
        
def dflt_interf (family):
    if (family == "iCE40UP"):
        return "LMMI"
    else :
        return "APB"

# ==============================================================================
# plugin.py
# ==============================================================================