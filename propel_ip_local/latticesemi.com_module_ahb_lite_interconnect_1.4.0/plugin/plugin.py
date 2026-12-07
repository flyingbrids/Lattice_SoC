# =============================================================================
# >>>>>>>>>>>>>>>>>>>>>>>>> COPYRIGHT NOTICE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
# -----------------------------------------------------------------------------
#   Copyright (c) 2017 by Lattice Semiconductor Corporation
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
# Version               : 1.0
# Author(s)             :
# Mod. Date             :
# Changes Made          :
# ==============================================================================
import math
import sys

# ------------------------------------------------------------------------------
# Classes
# ------------------------------------------------------------------------------

# GLobal Variables
base_addr_list     = [[0 for x in range(9)] for y in range(33)]
base_addr_list_ok  = 1
max_addr_list      = [[0 for x in range(9)] for y in range(33)]
max_addr_list_ok   = 1
fragment_list      = [1 for y in range(32)]

range_00 = 0

#initialize
#if(range_00 == 0):
#for y in range(0, 32):
#  for x in range(0, 8):
#    base_addr_list[y][x] = 8192*y + 1024*x
#    max_addr_list[y][x]  = base_addr_list[y][x] + 1023

# ------------------------------------------------------------------------------
# Internal Functions
# ------------------------------------------------------------------------------
def convToDec(x):
    return {
        '0': 0,
        '1': 1,
        '2': 2,
        '3': 3,
        '4': 4,
        '5': 5,
        '6': 6,
        '7': 7,
        '8': 8,
        '9': 9,
        'A': 10,
        'B': 11,
        'C': 12,
        'D': 13,
        'E': 14,
        'F': 15
    }.get(x, 16)

# Returns 0 for no hex error
def int_check_hex_val(val):
  ret  = 0
#  list = int_str_to_list(val.upper())
  str_len = len(val)
#  list = int_str_to_list(val.capitalize())
  for i1 in range(0, str_len):
    ch = val[i1].capitalize()
    if (convToDec(ch)==16):
      ret = 1
#  PluginUtil.post_error('val = '+val+ 'ret='+str(ret))
  return ret

def get_baddr_val(baddr):
  if (int_check_hex_val(baddr) == 1):
    base_addr_list_ok  = 0;
    return 0
  else:
    return int(baddr,16)

def get_max_addr_val(baddr, range_s):
  range = 1024
  if (int_check_hex_val(range_s) == 0):
    range = int(range_s, 16)
  else :
    max_addr_list_ok = 0
  return baddr + range - 1

#Long initialization to prevent data loss from IP Platform's re-initialization issue (DNG-6967)

base_addr_list[0][0] = get_baddr_val(s0_baddr_0)
base_addr_list[0][1] = get_baddr_val(s0_baddr_1)
base_addr_list[0][2] = get_baddr_val(s0_baddr_2)
base_addr_list[0][3] = get_baddr_val(s0_baddr_3)
base_addr_list[0][4] = get_baddr_val(s0_baddr_4)
base_addr_list[0][5] = get_baddr_val(s0_baddr_5)
base_addr_list[0][6] = get_baddr_val(s0_baddr_6)
base_addr_list[0][7] = get_baddr_val(s0_baddr_7)
base_addr_list[1][0] = get_baddr_val(s1_baddr_0)
base_addr_list[1][1] = get_baddr_val(s1_baddr_1)
base_addr_list[1][2] = get_baddr_val(s1_baddr_2)
base_addr_list[1][3] = get_baddr_val(s1_baddr_3)
base_addr_list[1][4] = get_baddr_val(s1_baddr_4)
base_addr_list[1][5] = get_baddr_val(s1_baddr_5)
base_addr_list[1][6] = get_baddr_val(s1_baddr_6)
base_addr_list[1][7] = get_baddr_val(s1_baddr_7)
base_addr_list[2][0] = get_baddr_val(s2_baddr_0)
base_addr_list[2][1] = get_baddr_val(s2_baddr_1)
base_addr_list[2][2] = get_baddr_val(s2_baddr_2)
base_addr_list[2][3] = get_baddr_val(s2_baddr_3)
base_addr_list[2][4] = get_baddr_val(s2_baddr_4)
base_addr_list[2][5] = get_baddr_val(s2_baddr_5)
base_addr_list[2][6] = get_baddr_val(s2_baddr_6)
base_addr_list[2][7] = get_baddr_val(s2_baddr_7)
base_addr_list[3][0] = get_baddr_val(s3_baddr_0)
base_addr_list[3][1] = get_baddr_val(s3_baddr_1)
base_addr_list[3][2] = get_baddr_val(s3_baddr_2)
base_addr_list[3][3] = get_baddr_val(s3_baddr_3)
base_addr_list[3][4] = get_baddr_val(s3_baddr_4)
base_addr_list[3][5] = get_baddr_val(s3_baddr_5)
base_addr_list[3][6] = get_baddr_val(s3_baddr_6)
base_addr_list[3][7] = get_baddr_val(s3_baddr_7)
base_addr_list[4][0] = get_baddr_val(s4_baddr_0)
base_addr_list[4][1] = get_baddr_val(s4_baddr_1)
base_addr_list[4][2] = get_baddr_val(s4_baddr_2)
base_addr_list[4][3] = get_baddr_val(s4_baddr_3)
base_addr_list[4][4] = get_baddr_val(s4_baddr_4)
base_addr_list[4][5] = get_baddr_val(s4_baddr_5)
base_addr_list[4][6] = get_baddr_val(s4_baddr_6)
base_addr_list[4][7] = get_baddr_val(s4_baddr_7)
base_addr_list[5][0] = get_baddr_val(s5_baddr_0)
base_addr_list[5][1] = get_baddr_val(s5_baddr_1)
base_addr_list[5][2] = get_baddr_val(s5_baddr_2)
base_addr_list[5][3] = get_baddr_val(s5_baddr_3)
base_addr_list[5][4] = get_baddr_val(s5_baddr_4)
base_addr_list[5][5] = get_baddr_val(s5_baddr_5)
base_addr_list[5][6] = get_baddr_val(s5_baddr_6)
base_addr_list[5][7] = get_baddr_val(s5_baddr_7)
base_addr_list[6][0] = get_baddr_val(s6_baddr_0)
base_addr_list[6][1] = get_baddr_val(s6_baddr_1)
base_addr_list[6][2] = get_baddr_val(s6_baddr_2)
base_addr_list[6][3] = get_baddr_val(s6_baddr_3)
base_addr_list[6][4] = get_baddr_val(s6_baddr_4)
base_addr_list[6][5] = get_baddr_val(s6_baddr_5)
base_addr_list[6][6] = get_baddr_val(s6_baddr_6)
base_addr_list[6][7] = get_baddr_val(s6_baddr_7)
base_addr_list[7][0] = get_baddr_val(s7_baddr_0)
base_addr_list[7][1] = get_baddr_val(s7_baddr_1)
base_addr_list[7][2] = get_baddr_val(s7_baddr_2)
base_addr_list[7][3] = get_baddr_val(s7_baddr_3)
base_addr_list[7][4] = get_baddr_val(s7_baddr_4)
base_addr_list[7][5] = get_baddr_val(s7_baddr_5)
base_addr_list[7][6] = get_baddr_val(s7_baddr_6)
base_addr_list[7][7] = get_baddr_val(s7_baddr_7)
base_addr_list[8][0] = get_baddr_val(s8_baddr_0)
base_addr_list[8][1] = get_baddr_val(s8_baddr_1)
base_addr_list[8][2] = get_baddr_val(s8_baddr_2)
base_addr_list[8][3] = get_baddr_val(s8_baddr_3)
base_addr_list[8][4] = get_baddr_val(s8_baddr_4)
base_addr_list[8][5] = get_baddr_val(s8_baddr_5)
base_addr_list[8][6] = get_baddr_val(s8_baddr_6)
base_addr_list[8][7] = get_baddr_val(s8_baddr_7)
base_addr_list[9][0] = get_baddr_val(s9_baddr_0)
base_addr_list[9][1] = get_baddr_val(s9_baddr_1)
base_addr_list[9][2] = get_baddr_val(s9_baddr_2)
base_addr_list[9][3] = get_baddr_val(s9_baddr_3)
base_addr_list[9][4] = get_baddr_val(s9_baddr_4)
base_addr_list[9][5] = get_baddr_val(s9_baddr_5)
base_addr_list[9][6] = get_baddr_val(s9_baddr_6)
base_addr_list[9][7] = get_baddr_val(s9_baddr_7)
base_addr_list[10][0] = get_baddr_val(s10_baddr_0)
base_addr_list[10][1] = get_baddr_val(s10_baddr_1)
base_addr_list[10][2] = get_baddr_val(s10_baddr_2)
base_addr_list[10][3] = get_baddr_val(s10_baddr_3)
base_addr_list[10][4] = get_baddr_val(s10_baddr_4)
base_addr_list[10][5] = get_baddr_val(s10_baddr_5)
base_addr_list[10][6] = get_baddr_val(s10_baddr_6)
base_addr_list[10][7] = get_baddr_val(s10_baddr_7)
base_addr_list[11][0] = get_baddr_val(s11_baddr_0)
base_addr_list[11][1] = get_baddr_val(s11_baddr_1)
base_addr_list[11][2] = get_baddr_val(s11_baddr_2)
base_addr_list[11][3] = get_baddr_val(s11_baddr_3)
base_addr_list[11][4] = get_baddr_val(s11_baddr_4)
base_addr_list[11][5] = get_baddr_val(s11_baddr_5)
base_addr_list[11][6] = get_baddr_val(s11_baddr_6)
base_addr_list[11][7] = get_baddr_val(s11_baddr_7)
base_addr_list[12][0] = get_baddr_val(s12_baddr_0)
base_addr_list[12][1] = get_baddr_val(s12_baddr_1)
base_addr_list[12][2] = get_baddr_val(s12_baddr_2)
base_addr_list[12][3] = get_baddr_val(s12_baddr_3)
base_addr_list[12][4] = get_baddr_val(s12_baddr_4)
base_addr_list[12][5] = get_baddr_val(s12_baddr_5)
base_addr_list[12][6] = get_baddr_val(s12_baddr_6)
base_addr_list[12][7] = get_baddr_val(s12_baddr_7)
base_addr_list[13][0] = get_baddr_val(s13_baddr_0)
base_addr_list[13][1] = get_baddr_val(s13_baddr_1)
base_addr_list[13][2] = get_baddr_val(s13_baddr_2)
base_addr_list[13][3] = get_baddr_val(s13_baddr_3)
base_addr_list[13][4] = get_baddr_val(s13_baddr_4)
base_addr_list[13][5] = get_baddr_val(s13_baddr_5)
base_addr_list[13][6] = get_baddr_val(s13_baddr_6)
base_addr_list[13][7] = get_baddr_val(s13_baddr_7)
base_addr_list[14][0] = get_baddr_val(s14_baddr_0)
base_addr_list[14][1] = get_baddr_val(s14_baddr_1)
base_addr_list[14][2] = get_baddr_val(s14_baddr_2)
base_addr_list[14][3] = get_baddr_val(s14_baddr_3)
base_addr_list[14][4] = get_baddr_val(s14_baddr_4)
base_addr_list[14][5] = get_baddr_val(s14_baddr_5)
base_addr_list[14][6] = get_baddr_val(s14_baddr_6)
base_addr_list[14][7] = get_baddr_val(s14_baddr_7)
base_addr_list[15][0] = get_baddr_val(s15_baddr_0)
base_addr_list[15][1] = get_baddr_val(s15_baddr_1)
base_addr_list[15][2] = get_baddr_val(s15_baddr_2)
base_addr_list[15][3] = get_baddr_val(s15_baddr_3)
base_addr_list[15][4] = get_baddr_val(s15_baddr_4)
base_addr_list[15][5] = get_baddr_val(s15_baddr_5)
base_addr_list[15][6] = get_baddr_val(s15_baddr_6)
base_addr_list[15][7] = get_baddr_val(s15_baddr_7)
base_addr_list[16][0] = get_baddr_val(s16_baddr_0)
base_addr_list[16][1] = get_baddr_val(s16_baddr_1)
base_addr_list[16][2] = get_baddr_val(s16_baddr_2)
base_addr_list[16][3] = get_baddr_val(s16_baddr_3)
base_addr_list[16][4] = get_baddr_val(s16_baddr_4)
base_addr_list[16][5] = get_baddr_val(s16_baddr_5)
base_addr_list[16][6] = get_baddr_val(s16_baddr_6)
base_addr_list[16][7] = get_baddr_val(s16_baddr_7)
base_addr_list[17][0] = get_baddr_val(s17_baddr_0)
base_addr_list[17][1] = get_baddr_val(s17_baddr_1)
base_addr_list[17][2] = get_baddr_val(s17_baddr_2)
base_addr_list[17][3] = get_baddr_val(s17_baddr_3)
base_addr_list[17][4] = get_baddr_val(s17_baddr_4)
base_addr_list[17][5] = get_baddr_val(s17_baddr_5)
base_addr_list[17][6] = get_baddr_val(s17_baddr_6)
base_addr_list[17][7] = get_baddr_val(s17_baddr_7)
base_addr_list[18][0] = get_baddr_val(s18_baddr_0)
base_addr_list[18][1] = get_baddr_val(s18_baddr_1)
base_addr_list[18][2] = get_baddr_val(s18_baddr_2)
base_addr_list[18][3] = get_baddr_val(s18_baddr_3)
base_addr_list[18][4] = get_baddr_val(s18_baddr_4)
base_addr_list[18][5] = get_baddr_val(s18_baddr_5)
base_addr_list[18][6] = get_baddr_val(s18_baddr_6)
base_addr_list[18][7] = get_baddr_val(s18_baddr_7)
base_addr_list[19][0] = get_baddr_val(s19_baddr_0)
base_addr_list[19][1] = get_baddr_val(s19_baddr_1)
base_addr_list[19][2] = get_baddr_val(s19_baddr_2)
base_addr_list[19][3] = get_baddr_val(s19_baddr_3)
base_addr_list[19][4] = get_baddr_val(s19_baddr_4)
base_addr_list[19][5] = get_baddr_val(s19_baddr_5)
base_addr_list[19][6] = get_baddr_val(s19_baddr_6)
base_addr_list[19][7] = get_baddr_val(s19_baddr_7)
base_addr_list[20][0] = get_baddr_val(s20_baddr_0)
base_addr_list[20][1] = get_baddr_val(s20_baddr_1)
base_addr_list[20][2] = get_baddr_val(s20_baddr_2)
base_addr_list[20][3] = get_baddr_val(s20_baddr_3)
base_addr_list[20][4] = get_baddr_val(s20_baddr_4)
base_addr_list[20][5] = get_baddr_val(s20_baddr_5)
base_addr_list[20][6] = get_baddr_val(s20_baddr_6)
base_addr_list[20][7] = get_baddr_val(s20_baddr_7)
base_addr_list[21][0] = get_baddr_val(s21_baddr_0)
base_addr_list[21][1] = get_baddr_val(s21_baddr_1)
base_addr_list[21][2] = get_baddr_val(s21_baddr_2)
base_addr_list[21][3] = get_baddr_val(s21_baddr_3)
base_addr_list[21][4] = get_baddr_val(s21_baddr_4)
base_addr_list[21][5] = get_baddr_val(s21_baddr_5)
base_addr_list[21][6] = get_baddr_val(s21_baddr_6)
base_addr_list[21][7] = get_baddr_val(s21_baddr_7)
base_addr_list[22][0] = get_baddr_val(s22_baddr_0)
base_addr_list[22][1] = get_baddr_val(s22_baddr_1)
base_addr_list[22][2] = get_baddr_val(s22_baddr_2)
base_addr_list[22][3] = get_baddr_val(s22_baddr_3)
base_addr_list[22][4] = get_baddr_val(s22_baddr_4)
base_addr_list[22][5] = get_baddr_val(s22_baddr_5)
base_addr_list[22][6] = get_baddr_val(s22_baddr_6)
base_addr_list[22][7] = get_baddr_val(s22_baddr_7)
base_addr_list[23][0] = get_baddr_val(s23_baddr_0)
base_addr_list[23][1] = get_baddr_val(s23_baddr_1)
base_addr_list[23][2] = get_baddr_val(s23_baddr_2)
base_addr_list[23][3] = get_baddr_val(s23_baddr_3)
base_addr_list[23][4] = get_baddr_val(s23_baddr_4)
base_addr_list[23][5] = get_baddr_val(s23_baddr_5)
base_addr_list[23][6] = get_baddr_val(s23_baddr_6)
base_addr_list[23][7] = get_baddr_val(s23_baddr_7)
base_addr_list[24][0] = get_baddr_val(s24_baddr_0)
base_addr_list[24][1] = get_baddr_val(s24_baddr_1)
base_addr_list[24][2] = get_baddr_val(s24_baddr_2)
base_addr_list[24][3] = get_baddr_val(s24_baddr_3)
base_addr_list[24][4] = get_baddr_val(s24_baddr_4)
base_addr_list[24][5] = get_baddr_val(s24_baddr_5)
base_addr_list[24][6] = get_baddr_val(s24_baddr_6)
base_addr_list[24][7] = get_baddr_val(s24_baddr_7)
base_addr_list[25][0] = get_baddr_val(s25_baddr_0)
base_addr_list[25][1] = get_baddr_val(s25_baddr_1)
base_addr_list[25][2] = get_baddr_val(s25_baddr_2)
base_addr_list[25][3] = get_baddr_val(s25_baddr_3)
base_addr_list[25][4] = get_baddr_val(s25_baddr_4)
base_addr_list[25][5] = get_baddr_val(s25_baddr_5)
base_addr_list[25][6] = get_baddr_val(s25_baddr_6)
base_addr_list[25][7] = get_baddr_val(s25_baddr_7)
base_addr_list[26][0] = get_baddr_val(s26_baddr_0)
base_addr_list[26][1] = get_baddr_val(s26_baddr_1)
base_addr_list[26][2] = get_baddr_val(s26_baddr_2)
base_addr_list[26][3] = get_baddr_val(s26_baddr_3)
base_addr_list[26][4] = get_baddr_val(s26_baddr_4)
base_addr_list[26][5] = get_baddr_val(s26_baddr_5)
base_addr_list[26][6] = get_baddr_val(s26_baddr_6)
base_addr_list[26][7] = get_baddr_val(s26_baddr_7)
base_addr_list[27][0] = get_baddr_val(s27_baddr_0)
base_addr_list[27][1] = get_baddr_val(s27_baddr_1)
base_addr_list[27][2] = get_baddr_val(s27_baddr_2)
base_addr_list[27][3] = get_baddr_val(s27_baddr_3)
base_addr_list[27][4] = get_baddr_val(s27_baddr_4)
base_addr_list[27][5] = get_baddr_val(s27_baddr_5)
base_addr_list[27][6] = get_baddr_val(s27_baddr_6)
base_addr_list[27][7] = get_baddr_val(s27_baddr_7)
base_addr_list[28][0] = get_baddr_val(s28_baddr_0)
base_addr_list[28][1] = get_baddr_val(s28_baddr_1)
base_addr_list[28][2] = get_baddr_val(s28_baddr_2)
base_addr_list[28][3] = get_baddr_val(s28_baddr_3)
base_addr_list[28][4] = get_baddr_val(s28_baddr_4)
base_addr_list[28][5] = get_baddr_val(s28_baddr_5)
base_addr_list[28][6] = get_baddr_val(s28_baddr_6)
base_addr_list[28][7] = get_baddr_val(s28_baddr_7)
base_addr_list[29][0] = get_baddr_val(s29_baddr_0)
base_addr_list[29][1] = get_baddr_val(s29_baddr_1)
base_addr_list[29][2] = get_baddr_val(s29_baddr_2)
base_addr_list[29][3] = get_baddr_val(s29_baddr_3)
base_addr_list[29][4] = get_baddr_val(s29_baddr_4)
base_addr_list[29][5] = get_baddr_val(s29_baddr_5)
base_addr_list[29][6] = get_baddr_val(s29_baddr_6)
base_addr_list[29][7] = get_baddr_val(s29_baddr_7)
base_addr_list[30][0] = get_baddr_val(s30_baddr_0)
base_addr_list[30][1] = get_baddr_val(s30_baddr_1)
base_addr_list[30][2] = get_baddr_val(s30_baddr_2)
base_addr_list[30][3] = get_baddr_val(s30_baddr_3)
base_addr_list[30][4] = get_baddr_val(s30_baddr_4)
base_addr_list[30][5] = get_baddr_val(s30_baddr_5)
base_addr_list[30][6] = get_baddr_val(s30_baddr_6)
base_addr_list[30][7] = get_baddr_val(s30_baddr_7)
base_addr_list[31][0] = get_baddr_val(s31_baddr_0)
base_addr_list[31][1] = get_baddr_val(s31_baddr_1)
base_addr_list[31][2] = get_baddr_val(s31_baddr_2)
base_addr_list[31][3] = get_baddr_val(s31_baddr_3)
base_addr_list[31][4] = get_baddr_val(s31_baddr_4)
base_addr_list[31][5] = get_baddr_val(s31_baddr_5)
base_addr_list[31][6] = get_baddr_val(s31_baddr_6)
base_addr_list[31][7] = get_baddr_val(s31_baddr_7)

max_addr_list[0][0]  = get_max_addr_val(base_addr_list[0][0],s0_addr_range_0)
max_addr_list[0][1]  = get_max_addr_val(base_addr_list[0][1],s0_addr_range_1)
max_addr_list[0][2]  = get_max_addr_val(base_addr_list[0][2],s0_addr_range_2)
max_addr_list[0][3]  = get_max_addr_val(base_addr_list[0][3],s0_addr_range_3)
max_addr_list[0][4]  = get_max_addr_val(base_addr_list[0][4],s0_addr_range_4)
max_addr_list[0][5]  = get_max_addr_val(base_addr_list[0][5],s0_addr_range_5)
max_addr_list[0][6]  = get_max_addr_val(base_addr_list[0][6],s0_addr_range_6)
max_addr_list[0][7]  = get_max_addr_val(base_addr_list[0][7],s0_addr_range_7)
max_addr_list[1][0]  = get_max_addr_val(base_addr_list[1][0],s1_addr_range_0)
max_addr_list[1][1]  = get_max_addr_val(base_addr_list[1][1],s1_addr_range_1)
max_addr_list[1][2]  = get_max_addr_val(base_addr_list[1][2],s1_addr_range_2)
max_addr_list[1][3]  = get_max_addr_val(base_addr_list[1][3],s1_addr_range_3)
max_addr_list[1][4]  = get_max_addr_val(base_addr_list[1][4],s1_addr_range_4)
max_addr_list[1][5]  = get_max_addr_val(base_addr_list[1][5],s1_addr_range_5)
max_addr_list[1][6]  = get_max_addr_val(base_addr_list[1][6],s1_addr_range_6)
max_addr_list[1][7]  = get_max_addr_val(base_addr_list[1][7],s1_addr_range_7)
max_addr_list[2][0]  = get_max_addr_val(base_addr_list[2][0],s2_addr_range_0)
max_addr_list[2][1]  = get_max_addr_val(base_addr_list[2][1],s2_addr_range_1)
max_addr_list[2][2]  = get_max_addr_val(base_addr_list[2][2],s2_addr_range_2)
max_addr_list[2][3]  = get_max_addr_val(base_addr_list[2][3],s2_addr_range_3)
max_addr_list[2][4]  = get_max_addr_val(base_addr_list[2][4],s2_addr_range_4)
max_addr_list[2][5]  = get_max_addr_val(base_addr_list[2][5],s2_addr_range_5)
max_addr_list[2][6]  = get_max_addr_val(base_addr_list[2][6],s2_addr_range_6)
max_addr_list[2][7]  = get_max_addr_val(base_addr_list[2][7],s2_addr_range_7)
max_addr_list[3][0]  = get_max_addr_val(base_addr_list[3][0],s3_addr_range_0)
max_addr_list[3][1]  = get_max_addr_val(base_addr_list[3][1],s3_addr_range_1)
max_addr_list[3][2]  = get_max_addr_val(base_addr_list[3][2],s3_addr_range_2)
max_addr_list[3][3]  = get_max_addr_val(base_addr_list[3][3],s3_addr_range_3)
max_addr_list[3][4]  = get_max_addr_val(base_addr_list[3][4],s3_addr_range_4)
max_addr_list[3][5]  = get_max_addr_val(base_addr_list[3][5],s3_addr_range_5)
max_addr_list[3][6]  = get_max_addr_val(base_addr_list[3][6],s3_addr_range_6)
max_addr_list[3][7]  = get_max_addr_val(base_addr_list[3][7],s3_addr_range_7)
max_addr_list[4][0]  = get_max_addr_val(base_addr_list[4][0],s4_addr_range_0)
max_addr_list[4][1]  = get_max_addr_val(base_addr_list[4][1],s4_addr_range_1)
max_addr_list[4][2]  = get_max_addr_val(base_addr_list[4][2],s4_addr_range_2)
max_addr_list[4][3]  = get_max_addr_val(base_addr_list[4][3],s4_addr_range_3)
max_addr_list[4][4]  = get_max_addr_val(base_addr_list[4][4],s4_addr_range_4)
max_addr_list[4][5]  = get_max_addr_val(base_addr_list[4][5],s4_addr_range_5)
max_addr_list[4][6]  = get_max_addr_val(base_addr_list[4][6],s4_addr_range_6)
max_addr_list[4][7]  = get_max_addr_val(base_addr_list[4][7],s4_addr_range_7)
max_addr_list[5][0]  = get_max_addr_val(base_addr_list[5][0],s5_addr_range_0)
max_addr_list[5][1]  = get_max_addr_val(base_addr_list[5][1],s5_addr_range_1)
max_addr_list[5][2]  = get_max_addr_val(base_addr_list[5][2],s5_addr_range_2)
max_addr_list[5][3]  = get_max_addr_val(base_addr_list[5][3],s5_addr_range_3)
max_addr_list[5][4]  = get_max_addr_val(base_addr_list[5][4],s5_addr_range_4)
max_addr_list[5][5]  = get_max_addr_val(base_addr_list[5][5],s5_addr_range_5)
max_addr_list[5][6]  = get_max_addr_val(base_addr_list[5][6],s5_addr_range_6)
max_addr_list[5][7]  = get_max_addr_val(base_addr_list[5][7],s5_addr_range_7)
max_addr_list[6][0]  = get_max_addr_val(base_addr_list[6][0],s6_addr_range_0)
max_addr_list[6][1]  = get_max_addr_val(base_addr_list[6][1],s6_addr_range_1)
max_addr_list[6][2]  = get_max_addr_val(base_addr_list[6][2],s6_addr_range_2)
max_addr_list[6][3]  = get_max_addr_val(base_addr_list[6][3],s6_addr_range_3)
max_addr_list[6][4]  = get_max_addr_val(base_addr_list[6][4],s6_addr_range_4)
max_addr_list[6][5]  = get_max_addr_val(base_addr_list[6][5],s6_addr_range_5)
max_addr_list[6][6]  = get_max_addr_val(base_addr_list[6][6],s6_addr_range_6)
max_addr_list[6][7]  = get_max_addr_val(base_addr_list[6][7],s6_addr_range_7)
max_addr_list[7][0]  = get_max_addr_val(base_addr_list[7][0],s7_addr_range_0)
max_addr_list[7][1]  = get_max_addr_val(base_addr_list[7][1],s7_addr_range_1)
max_addr_list[7][2]  = get_max_addr_val(base_addr_list[7][2],s7_addr_range_2)
max_addr_list[7][3]  = get_max_addr_val(base_addr_list[7][3],s7_addr_range_3)
max_addr_list[7][4]  = get_max_addr_val(base_addr_list[7][4],s7_addr_range_4)
max_addr_list[7][5]  = get_max_addr_val(base_addr_list[7][5],s7_addr_range_5)
max_addr_list[7][6]  = get_max_addr_val(base_addr_list[7][6],s7_addr_range_6)
max_addr_list[7][7]  = get_max_addr_val(base_addr_list[7][7],s7_addr_range_7)
max_addr_list[8][0]  = get_max_addr_val(base_addr_list[8][0],s8_addr_range_0)
max_addr_list[8][1]  = get_max_addr_val(base_addr_list[8][1],s8_addr_range_1)
max_addr_list[8][2]  = get_max_addr_val(base_addr_list[8][2],s8_addr_range_2)
max_addr_list[8][3]  = get_max_addr_val(base_addr_list[8][3],s8_addr_range_3)
max_addr_list[8][4]  = get_max_addr_val(base_addr_list[8][4],s8_addr_range_4)
max_addr_list[8][5]  = get_max_addr_val(base_addr_list[8][5],s8_addr_range_5)
max_addr_list[8][6]  = get_max_addr_val(base_addr_list[8][6],s8_addr_range_6)
max_addr_list[8][7]  = get_max_addr_val(base_addr_list[8][7],s8_addr_range_7)
max_addr_list[9][0]  = get_max_addr_val(base_addr_list[9][0],s9_addr_range_0)
max_addr_list[9][1]  = get_max_addr_val(base_addr_list[9][1],s9_addr_range_1)
max_addr_list[9][2]  = get_max_addr_val(base_addr_list[9][2],s9_addr_range_2)
max_addr_list[9][3]  = get_max_addr_val(base_addr_list[9][3],s9_addr_range_3)
max_addr_list[9][4]  = get_max_addr_val(base_addr_list[9][4],s9_addr_range_4)
max_addr_list[9][5]  = get_max_addr_val(base_addr_list[9][5],s9_addr_range_5)
max_addr_list[9][6]  = get_max_addr_val(base_addr_list[9][6],s9_addr_range_6)
max_addr_list[9][7]  = get_max_addr_val(base_addr_list[9][7],s9_addr_range_7)
max_addr_list[10][0]  = get_max_addr_val(base_addr_list[10][0],s10_addr_range_0)
max_addr_list[10][1]  = get_max_addr_val(base_addr_list[10][1],s10_addr_range_1)
max_addr_list[10][2]  = get_max_addr_val(base_addr_list[10][2],s10_addr_range_2)
max_addr_list[10][3]  = get_max_addr_val(base_addr_list[10][3],s10_addr_range_3)
max_addr_list[10][4]  = get_max_addr_val(base_addr_list[10][4],s10_addr_range_4)
max_addr_list[10][5]  = get_max_addr_val(base_addr_list[10][5],s10_addr_range_5)
max_addr_list[10][6]  = get_max_addr_val(base_addr_list[10][6],s10_addr_range_6)
max_addr_list[10][7]  = get_max_addr_val(base_addr_list[10][7],s10_addr_range_7)
max_addr_list[11][0]  = get_max_addr_val(base_addr_list[11][0],s11_addr_range_0)
max_addr_list[11][1]  = get_max_addr_val(base_addr_list[11][1],s11_addr_range_1)
max_addr_list[11][2]  = get_max_addr_val(base_addr_list[11][2],s11_addr_range_2)
max_addr_list[11][3]  = get_max_addr_val(base_addr_list[11][3],s11_addr_range_3)
max_addr_list[11][4]  = get_max_addr_val(base_addr_list[11][4],s11_addr_range_4)
max_addr_list[11][5]  = get_max_addr_val(base_addr_list[11][5],s11_addr_range_5)
max_addr_list[11][6]  = get_max_addr_val(base_addr_list[11][6],s11_addr_range_6)
max_addr_list[11][7]  = get_max_addr_val(base_addr_list[11][7],s11_addr_range_7)
max_addr_list[12][0]  = get_max_addr_val(base_addr_list[12][0],s12_addr_range_0)
max_addr_list[12][1]  = get_max_addr_val(base_addr_list[12][1],s12_addr_range_1)
max_addr_list[12][2]  = get_max_addr_val(base_addr_list[12][2],s12_addr_range_2)
max_addr_list[12][3]  = get_max_addr_val(base_addr_list[12][3],s12_addr_range_3)
max_addr_list[12][4]  = get_max_addr_val(base_addr_list[12][4],s12_addr_range_4)
max_addr_list[12][5]  = get_max_addr_val(base_addr_list[12][5],s12_addr_range_5)
max_addr_list[12][6]  = get_max_addr_val(base_addr_list[12][6],s12_addr_range_6)
max_addr_list[12][7]  = get_max_addr_val(base_addr_list[12][7],s12_addr_range_7)
max_addr_list[13][0]  = get_max_addr_val(base_addr_list[13][0],s13_addr_range_0)
max_addr_list[13][1]  = get_max_addr_val(base_addr_list[13][1],s13_addr_range_1)
max_addr_list[13][2]  = get_max_addr_val(base_addr_list[13][2],s13_addr_range_2)
max_addr_list[13][3]  = get_max_addr_val(base_addr_list[13][3],s13_addr_range_3)
max_addr_list[13][4]  = get_max_addr_val(base_addr_list[13][4],s13_addr_range_4)
max_addr_list[13][5]  = get_max_addr_val(base_addr_list[13][5],s13_addr_range_5)
max_addr_list[13][6]  = get_max_addr_val(base_addr_list[13][6],s13_addr_range_6)
max_addr_list[13][7]  = get_max_addr_val(base_addr_list[13][7],s13_addr_range_7)
max_addr_list[14][0]  = get_max_addr_val(base_addr_list[14][0],s14_addr_range_0)
max_addr_list[14][1]  = get_max_addr_val(base_addr_list[14][1],s14_addr_range_1)
max_addr_list[14][2]  = get_max_addr_val(base_addr_list[14][2],s14_addr_range_2)
max_addr_list[14][3]  = get_max_addr_val(base_addr_list[14][3],s14_addr_range_3)
max_addr_list[14][4]  = get_max_addr_val(base_addr_list[14][4],s14_addr_range_4)
max_addr_list[14][5]  = get_max_addr_val(base_addr_list[14][5],s14_addr_range_5)
max_addr_list[14][6]  = get_max_addr_val(base_addr_list[14][6],s14_addr_range_6)
max_addr_list[14][7]  = get_max_addr_val(base_addr_list[14][7],s14_addr_range_7)
max_addr_list[15][0]  = get_max_addr_val(base_addr_list[15][0],s15_addr_range_0)
max_addr_list[15][1]  = get_max_addr_val(base_addr_list[15][1],s15_addr_range_1)
max_addr_list[15][2]  = get_max_addr_val(base_addr_list[15][2],s15_addr_range_2)
max_addr_list[15][3]  = get_max_addr_val(base_addr_list[15][3],s15_addr_range_3)
max_addr_list[15][4]  = get_max_addr_val(base_addr_list[15][4],s15_addr_range_4)
max_addr_list[15][5]  = get_max_addr_val(base_addr_list[15][5],s15_addr_range_5)
max_addr_list[15][6]  = get_max_addr_val(base_addr_list[15][6],s15_addr_range_6)
max_addr_list[15][7]  = get_max_addr_val(base_addr_list[15][7],s15_addr_range_7)
max_addr_list[16][0]  = get_max_addr_val(base_addr_list[16][0],s16_addr_range_0)
max_addr_list[16][1]  = get_max_addr_val(base_addr_list[16][1],s16_addr_range_1)
max_addr_list[16][2]  = get_max_addr_val(base_addr_list[16][2],s16_addr_range_2)
max_addr_list[16][3]  = get_max_addr_val(base_addr_list[16][3],s16_addr_range_3)
max_addr_list[16][4]  = get_max_addr_val(base_addr_list[16][4],s16_addr_range_4)
max_addr_list[16][5]  = get_max_addr_val(base_addr_list[16][5],s16_addr_range_5)
max_addr_list[16][6]  = get_max_addr_val(base_addr_list[16][6],s16_addr_range_6)
max_addr_list[16][7]  = get_max_addr_val(base_addr_list[16][7],s16_addr_range_7)
max_addr_list[17][0]  = get_max_addr_val(base_addr_list[17][0],s17_addr_range_0)
max_addr_list[17][1]  = get_max_addr_val(base_addr_list[17][1],s17_addr_range_1)
max_addr_list[17][2]  = get_max_addr_val(base_addr_list[17][2],s17_addr_range_2)
max_addr_list[17][3]  = get_max_addr_val(base_addr_list[17][3],s17_addr_range_3)
max_addr_list[17][4]  = get_max_addr_val(base_addr_list[17][4],s17_addr_range_4)
max_addr_list[17][5]  = get_max_addr_val(base_addr_list[17][5],s17_addr_range_5)
max_addr_list[17][6]  = get_max_addr_val(base_addr_list[17][6],s17_addr_range_6)
max_addr_list[17][7]  = get_max_addr_val(base_addr_list[17][7],s17_addr_range_7)
max_addr_list[18][0]  = get_max_addr_val(base_addr_list[18][0],s18_addr_range_0)
max_addr_list[18][1]  = get_max_addr_val(base_addr_list[18][1],s18_addr_range_1)
max_addr_list[18][2]  = get_max_addr_val(base_addr_list[18][2],s18_addr_range_2)
max_addr_list[18][3]  = get_max_addr_val(base_addr_list[18][3],s18_addr_range_3)
max_addr_list[18][4]  = get_max_addr_val(base_addr_list[18][4],s18_addr_range_4)
max_addr_list[18][5]  = get_max_addr_val(base_addr_list[18][5],s18_addr_range_5)
max_addr_list[18][6]  = get_max_addr_val(base_addr_list[18][6],s18_addr_range_6)
max_addr_list[18][7]  = get_max_addr_val(base_addr_list[18][7],s18_addr_range_7)
max_addr_list[19][0]  = get_max_addr_val(base_addr_list[19][0],s19_addr_range_0)
max_addr_list[19][1]  = get_max_addr_val(base_addr_list[19][1],s19_addr_range_1)
max_addr_list[19][2]  = get_max_addr_val(base_addr_list[19][2],s19_addr_range_2)
max_addr_list[19][3]  = get_max_addr_val(base_addr_list[19][3],s19_addr_range_3)
max_addr_list[19][4]  = get_max_addr_val(base_addr_list[19][4],s19_addr_range_4)
max_addr_list[19][5]  = get_max_addr_val(base_addr_list[19][5],s19_addr_range_5)
max_addr_list[19][6]  = get_max_addr_val(base_addr_list[19][6],s19_addr_range_6)
max_addr_list[19][7]  = get_max_addr_val(base_addr_list[19][7],s19_addr_range_7)
max_addr_list[20][0]  = get_max_addr_val(base_addr_list[20][0],s20_addr_range_0)
max_addr_list[20][1]  = get_max_addr_val(base_addr_list[20][1],s20_addr_range_1)
max_addr_list[20][2]  = get_max_addr_val(base_addr_list[20][2],s20_addr_range_2)
max_addr_list[20][3]  = get_max_addr_val(base_addr_list[20][3],s20_addr_range_3)
max_addr_list[20][4]  = get_max_addr_val(base_addr_list[20][4],s20_addr_range_4)
max_addr_list[20][5]  = get_max_addr_val(base_addr_list[20][5],s20_addr_range_5)
max_addr_list[20][6]  = get_max_addr_val(base_addr_list[20][6],s20_addr_range_6)
max_addr_list[20][7]  = get_max_addr_val(base_addr_list[20][7],s20_addr_range_7)
max_addr_list[21][0]  = get_max_addr_val(base_addr_list[21][0],s21_addr_range_0)
max_addr_list[21][1]  = get_max_addr_val(base_addr_list[21][1],s21_addr_range_1)
max_addr_list[21][2]  = get_max_addr_val(base_addr_list[21][2],s21_addr_range_2)
max_addr_list[21][3]  = get_max_addr_val(base_addr_list[21][3],s21_addr_range_3)
max_addr_list[21][4]  = get_max_addr_val(base_addr_list[21][4],s21_addr_range_4)
max_addr_list[21][5]  = get_max_addr_val(base_addr_list[21][5],s21_addr_range_5)
max_addr_list[21][6]  = get_max_addr_val(base_addr_list[21][6],s21_addr_range_6)
max_addr_list[21][7]  = get_max_addr_val(base_addr_list[21][7],s21_addr_range_7)
max_addr_list[22][0]  = get_max_addr_val(base_addr_list[22][0],s22_addr_range_0)
max_addr_list[22][1]  = get_max_addr_val(base_addr_list[22][1],s22_addr_range_1)
max_addr_list[22][2]  = get_max_addr_val(base_addr_list[22][2],s22_addr_range_2)
max_addr_list[22][3]  = get_max_addr_val(base_addr_list[22][3],s22_addr_range_3)
max_addr_list[22][4]  = get_max_addr_val(base_addr_list[22][4],s22_addr_range_4)
max_addr_list[22][5]  = get_max_addr_val(base_addr_list[22][5],s22_addr_range_5)
max_addr_list[22][6]  = get_max_addr_val(base_addr_list[22][6],s22_addr_range_6)
max_addr_list[22][7]  = get_max_addr_val(base_addr_list[22][7],s22_addr_range_7)
max_addr_list[23][0]  = get_max_addr_val(base_addr_list[23][0],s23_addr_range_0)
max_addr_list[23][1]  = get_max_addr_val(base_addr_list[23][1],s23_addr_range_1)
max_addr_list[23][2]  = get_max_addr_val(base_addr_list[23][2],s23_addr_range_2)
max_addr_list[23][3]  = get_max_addr_val(base_addr_list[23][3],s23_addr_range_3)
max_addr_list[23][4]  = get_max_addr_val(base_addr_list[23][4],s23_addr_range_4)
max_addr_list[23][5]  = get_max_addr_val(base_addr_list[23][5],s23_addr_range_5)
max_addr_list[23][6]  = get_max_addr_val(base_addr_list[23][6],s23_addr_range_6)
max_addr_list[23][7]  = get_max_addr_val(base_addr_list[23][7],s23_addr_range_7)
max_addr_list[24][0]  = get_max_addr_val(base_addr_list[24][0],s24_addr_range_0)
max_addr_list[24][1]  = get_max_addr_val(base_addr_list[24][1],s24_addr_range_1)
max_addr_list[24][2]  = get_max_addr_val(base_addr_list[24][2],s24_addr_range_2)
max_addr_list[24][3]  = get_max_addr_val(base_addr_list[24][3],s24_addr_range_3)
max_addr_list[24][4]  = get_max_addr_val(base_addr_list[24][4],s24_addr_range_4)
max_addr_list[24][5]  = get_max_addr_val(base_addr_list[24][5],s24_addr_range_5)
max_addr_list[24][6]  = get_max_addr_val(base_addr_list[24][6],s24_addr_range_6)
max_addr_list[24][7]  = get_max_addr_val(base_addr_list[24][7],s24_addr_range_7)
max_addr_list[25][0]  = get_max_addr_val(base_addr_list[25][0],s25_addr_range_0)
max_addr_list[25][1]  = get_max_addr_val(base_addr_list[25][1],s25_addr_range_1)
max_addr_list[25][2]  = get_max_addr_val(base_addr_list[25][2],s25_addr_range_2)
max_addr_list[25][3]  = get_max_addr_val(base_addr_list[25][3],s25_addr_range_3)
max_addr_list[25][4]  = get_max_addr_val(base_addr_list[25][4],s25_addr_range_4)
max_addr_list[25][5]  = get_max_addr_val(base_addr_list[25][5],s25_addr_range_5)
max_addr_list[25][6]  = get_max_addr_val(base_addr_list[25][6],s25_addr_range_6)
max_addr_list[25][7]  = get_max_addr_val(base_addr_list[25][7],s25_addr_range_7)
max_addr_list[26][0]  = get_max_addr_val(base_addr_list[26][0],s26_addr_range_0)
max_addr_list[26][1]  = get_max_addr_val(base_addr_list[26][1],s26_addr_range_1)
max_addr_list[26][2]  = get_max_addr_val(base_addr_list[26][2],s26_addr_range_2)
max_addr_list[26][3]  = get_max_addr_val(base_addr_list[26][3],s26_addr_range_3)
max_addr_list[26][4]  = get_max_addr_val(base_addr_list[26][4],s26_addr_range_4)
max_addr_list[26][5]  = get_max_addr_val(base_addr_list[26][5],s26_addr_range_5)
max_addr_list[26][6]  = get_max_addr_val(base_addr_list[26][6],s26_addr_range_6)
max_addr_list[26][7]  = get_max_addr_val(base_addr_list[26][7],s26_addr_range_7)
max_addr_list[27][0]  = get_max_addr_val(base_addr_list[27][0],s27_addr_range_0)
max_addr_list[27][1]  = get_max_addr_val(base_addr_list[27][1],s27_addr_range_1)
max_addr_list[27][2]  = get_max_addr_val(base_addr_list[27][2],s27_addr_range_2)
max_addr_list[27][3]  = get_max_addr_val(base_addr_list[27][3],s27_addr_range_3)
max_addr_list[27][4]  = get_max_addr_val(base_addr_list[27][4],s27_addr_range_4)
max_addr_list[27][5]  = get_max_addr_val(base_addr_list[27][5],s27_addr_range_5)
max_addr_list[27][6]  = get_max_addr_val(base_addr_list[27][6],s27_addr_range_6)
max_addr_list[27][7]  = get_max_addr_val(base_addr_list[27][7],s27_addr_range_7)
max_addr_list[28][0]  = get_max_addr_val(base_addr_list[28][0],s28_addr_range_0)
max_addr_list[28][1]  = get_max_addr_val(base_addr_list[28][1],s28_addr_range_1)
max_addr_list[28][2]  = get_max_addr_val(base_addr_list[28][2],s28_addr_range_2)
max_addr_list[28][3]  = get_max_addr_val(base_addr_list[28][3],s28_addr_range_3)
max_addr_list[28][4]  = get_max_addr_val(base_addr_list[28][4],s28_addr_range_4)
max_addr_list[28][5]  = get_max_addr_val(base_addr_list[28][5],s28_addr_range_5)
max_addr_list[28][6]  = get_max_addr_val(base_addr_list[28][6],s28_addr_range_6)
max_addr_list[28][7]  = get_max_addr_val(base_addr_list[28][7],s28_addr_range_7)
max_addr_list[29][0]  = get_max_addr_val(base_addr_list[29][0],s29_addr_range_0)
max_addr_list[29][1]  = get_max_addr_val(base_addr_list[29][1],s29_addr_range_1)
max_addr_list[29][2]  = get_max_addr_val(base_addr_list[29][2],s29_addr_range_2)
max_addr_list[29][3]  = get_max_addr_val(base_addr_list[29][3],s29_addr_range_3)
max_addr_list[29][4]  = get_max_addr_val(base_addr_list[29][4],s29_addr_range_4)
max_addr_list[29][5]  = get_max_addr_val(base_addr_list[29][5],s29_addr_range_5)
max_addr_list[29][6]  = get_max_addr_val(base_addr_list[29][6],s29_addr_range_6)
max_addr_list[29][7]  = get_max_addr_val(base_addr_list[29][7],s29_addr_range_7)
max_addr_list[30][0]  = get_max_addr_val(base_addr_list[30][0],s30_addr_range_0)
max_addr_list[30][1]  = get_max_addr_val(base_addr_list[30][1],s30_addr_range_1)
max_addr_list[30][2]  = get_max_addr_val(base_addr_list[30][2],s30_addr_range_2)
max_addr_list[30][3]  = get_max_addr_val(base_addr_list[30][3],s30_addr_range_3)
max_addr_list[30][4]  = get_max_addr_val(base_addr_list[30][4],s30_addr_range_4)
max_addr_list[30][5]  = get_max_addr_val(base_addr_list[30][5],s30_addr_range_5)
max_addr_list[30][6]  = get_max_addr_val(base_addr_list[30][6],s30_addr_range_6)
max_addr_list[30][7]  = get_max_addr_val(base_addr_list[30][7],s30_addr_range_7)
max_addr_list[31][0]  = get_max_addr_val(base_addr_list[31][0],s31_addr_range_0)
max_addr_list[31][1]  = get_max_addr_val(base_addr_list[31][1],s31_addr_range_1)
max_addr_list[31][2]  = get_max_addr_val(base_addr_list[31][2],s31_addr_range_2)
max_addr_list[31][3]  = get_max_addr_val(base_addr_list[31][3],s31_addr_range_3)
max_addr_list[31][4]  = get_max_addr_val(base_addr_list[31][4],s31_addr_range_4)
max_addr_list[31][5]  = get_max_addr_val(base_addr_list[31][5],s31_addr_range_5)
max_addr_list[31][6]  = get_max_addr_val(base_addr_list[31][6],s31_addr_range_6)
max_addr_list[31][7]  = get_max_addr_val(base_addr_list[31][7],s31_addr_range_7)


def int_get_prio_idx_list(num):

  # Subordinate 0
  list_0_0 = [s0_m00_pid,s0_m01_pid,s0_m02_pid,s0_m03_pid,s0_m04_pid,s0_m05_pid,s0_m06_pid,s0_m07_pid]
  list_0_1 = [s0_m08_pid,s0_m09_pid,s0_m10_pid,s0_m11_pid,s0_m12_pid,s0_m13_pid,s0_m14_pid,s0_m15_pid]
  list_0_2 = [s0_m16_pid,s0_m17_pid,s0_m18_pid,s0_m19_pid,s0_m20_pid,s0_m21_pid,s0_m22_pid,s0_m23_pid]
  list_0_3 = [s0_m24_pid,s0_m25_pid,s0_m26_pid,s0_m27_pid,s0_m28_pid,s0_m29_pid,s0_m30_pid,s0_m31_pid]
  list_0   = list_0_0 + list_0_1 + list_0_2 + list_0_3

  # Subordinate 1
  list_1_0 = [s1_m00_pid,s1_m01_pid,s1_m02_pid,s1_m03_pid,s1_m04_pid,s1_m05_pid,s1_m06_pid,s1_m07_pid]
  list_1_1 = [s1_m08_pid,s1_m09_pid,s1_m10_pid,s1_m11_pid,s1_m12_pid,s1_m13_pid,s1_m14_pid,s1_m15_pid]
  list_1_2 = [s1_m16_pid,s1_m17_pid,s1_m18_pid,s1_m19_pid,s1_m20_pid,s1_m21_pid,s1_m22_pid,s1_m23_pid]
  list_1_3 = [s1_m24_pid,s1_m25_pid,s1_m26_pid,s1_m27_pid,s1_m28_pid,s1_m29_pid,s1_m30_pid,s1_m31_pid]
  list_1   = list_1_0 + list_1_1 + list_1_2 + list_1_3

  # Subordinate 2
  list_2_0 = [s2_m00_pid,s2_m01_pid,s2_m02_pid,s2_m03_pid,s2_m04_pid,s2_m05_pid,s2_m06_pid,s2_m07_pid]
  list_2_1 = [s2_m08_pid,s2_m09_pid,s2_m10_pid,s2_m11_pid,s2_m12_pid,s2_m13_pid,s2_m14_pid,s2_m15_pid]
  list_2_2 = [s2_m16_pid,s2_m17_pid,s2_m18_pid,s2_m19_pid,s2_m20_pid,s2_m21_pid,s2_m22_pid,s2_m23_pid]
  list_2_3 = [s2_m24_pid,s2_m25_pid,s2_m26_pid,s2_m27_pid,s2_m28_pid,s2_m29_pid,s2_m30_pid,s2_m31_pid]
  list_2   = list_2_0 + list_2_1 + list_2_2 + list_2_3

  # Subordinate 3
  list_3_0 = [s3_m00_pid,s3_m01_pid,s3_m02_pid,s3_m03_pid,s3_m04_pid,s3_m05_pid,s3_m06_pid,s3_m07_pid]
  list_3_1 = [s3_m08_pid,s3_m09_pid,s3_m10_pid,s3_m11_pid,s3_m12_pid,s3_m13_pid,s3_m14_pid,s3_m15_pid]
  list_3_2 = [s3_m16_pid,s3_m17_pid,s3_m18_pid,s3_m19_pid,s3_m20_pid,s3_m21_pid,s3_m22_pid,s3_m23_pid]
  list_3_3 = [s3_m24_pid,s3_m25_pid,s3_m26_pid,s3_m27_pid,s3_m28_pid,s3_m29_pid,s3_m30_pid,s3_m31_pid]
  list_3   = list_3_0 + list_3_1 + list_3_2 + list_3_3

  # Subordinate 4
  list_4_0 = [s4_m00_pid,s4_m01_pid,s4_m02_pid,s4_m03_pid,s4_m04_pid,s4_m05_pid,s4_m06_pid,s4_m07_pid]
  list_4_1 = [s4_m08_pid,s4_m09_pid,s4_m10_pid,s4_m11_pid,s4_m12_pid,s4_m13_pid,s4_m14_pid,s4_m15_pid]
  list_4_2 = [s4_m16_pid,s4_m17_pid,s4_m18_pid,s4_m19_pid,s4_m20_pid,s4_m21_pid,s4_m22_pid,s4_m23_pid]
  list_4_3 = [s4_m24_pid,s4_m25_pid,s4_m26_pid,s4_m27_pid,s4_m28_pid,s4_m29_pid,s4_m30_pid,s4_m31_pid]
  list_4   = list_4_0 + list_4_1 + list_4_2 + list_4_3

  # Subordinate 5
  list_5_0 = [s5_m00_pid,s5_m01_pid,s5_m02_pid,s5_m03_pid,s5_m04_pid,s5_m05_pid,s5_m06_pid,s5_m07_pid]
  list_5_1 = [s5_m08_pid,s5_m09_pid,s5_m10_pid,s5_m11_pid,s5_m12_pid,s5_m13_pid,s5_m14_pid,s5_m15_pid]
  list_5_2 = [s5_m16_pid,s5_m17_pid,s5_m18_pid,s5_m19_pid,s5_m20_pid,s5_m21_pid,s5_m22_pid,s5_m23_pid]
  list_5_3 = [s5_m24_pid,s5_m25_pid,s5_m26_pid,s5_m27_pid,s5_m28_pid,s5_m29_pid,s5_m30_pid,s5_m31_pid]
  list_5   = list_5_0 + list_5_1 + list_5_2 + list_5_3

  # Subordinate 6
  list_6_0 = [s6_m00_pid,s6_m01_pid,s6_m02_pid,s6_m03_pid,s6_m04_pid,s6_m05_pid,s6_m06_pid,s6_m07_pid]
  list_6_1 = [s6_m08_pid,s6_m09_pid,s6_m10_pid,s6_m11_pid,s6_m12_pid,s6_m13_pid,s6_m14_pid,s6_m15_pid]
  list_6_2 = [s6_m16_pid,s6_m17_pid,s6_m18_pid,s6_m19_pid,s6_m20_pid,s6_m21_pid,s6_m22_pid,s6_m23_pid]
  list_6_3 = [s6_m24_pid,s6_m25_pid,s6_m26_pid,s6_m27_pid,s6_m28_pid,s6_m29_pid,s6_m30_pid,s6_m31_pid]
  list_6   = list_6_0 + list_6_1 + list_6_2 + list_6_3

  # Subordinate 7
  list_7_0 = [s7_m00_pid,s7_m01_pid,s7_m02_pid,s7_m03_pid,s7_m04_pid,s7_m05_pid,s7_m06_pid,s7_m07_pid]
  list_7_1 = [s7_m08_pid,s7_m09_pid,s7_m10_pid,s7_m11_pid,s7_m12_pid,s7_m13_pid,s7_m14_pid,s7_m15_pid]
  list_7_2 = [s7_m16_pid,s7_m17_pid,s7_m18_pid,s7_m19_pid,s7_m20_pid,s7_m21_pid,s7_m22_pid,s7_m23_pid]
  list_7_3 = [s7_m24_pid,s7_m25_pid,s7_m26_pid,s7_m27_pid,s7_m28_pid,s7_m29_pid,s7_m30_pid,s7_m31_pid]
  list_7   = list_7_0 + list_7_1 + list_7_2 + list_7_3

  # Subordinate 8
  list_8_0 = [s8_m00_pid,s8_m01_pid,s8_m02_pid,s8_m03_pid,s8_m04_pid,s8_m05_pid,s8_m06_pid,s8_m07_pid]
  list_8_1 = [s8_m08_pid,s8_m09_pid,s8_m10_pid,s8_m11_pid,s8_m12_pid,s8_m13_pid,s8_m14_pid,s8_m15_pid]
  list_8_2 = [s8_m16_pid,s8_m17_pid,s8_m18_pid,s8_m19_pid,s8_m20_pid,s8_m21_pid,s8_m22_pid,s8_m23_pid]
  list_8_3 = [s8_m24_pid,s8_m25_pid,s8_m26_pid,s8_m27_pid,s8_m28_pid,s8_m29_pid,s8_m30_pid,s8_m31_pid]
  list_8   = list_8_0 + list_8_1 + list_8_2 + list_8_3

  # Subordinate 9
  list_9_0 = [s9_m00_pid,s9_m01_pid,s9_m02_pid,s9_m03_pid,s9_m04_pid,s9_m05_pid,s9_m06_pid,s9_m07_pid]
  list_9_1 = [s9_m08_pid,s9_m09_pid,s9_m10_pid,s9_m11_pid,s9_m12_pid,s9_m13_pid,s9_m14_pid,s9_m15_pid]
  list_9_2 = [s9_m16_pid,s9_m17_pid,s9_m18_pid,s9_m19_pid,s9_m20_pid,s9_m21_pid,s9_m22_pid,s9_m23_pid]
  list_9_3 = [s9_m24_pid,s9_m25_pid,s9_m26_pid,s9_m27_pid,s9_m28_pid,s9_m29_pid,s9_m30_pid,s9_m31_pid]
  list_9   = list_9_0 + list_9_1 + list_9_2 + list_9_3

  # Subordinate 10
  list_10_0 = [s10_m00_pid,s10_m01_pid,s10_m02_pid,s10_m03_pid,s10_m04_pid,s10_m05_pid,s10_m06_pid,s10_m07_pid]
  list_10_1 = [s10_m08_pid,s10_m09_pid,s10_m10_pid,s10_m11_pid,s10_m12_pid,s10_m13_pid,s10_m14_pid,s10_m15_pid]
  list_10_2 = [s10_m16_pid,s10_m17_pid,s10_m18_pid,s10_m19_pid,s10_m20_pid,s10_m21_pid,s10_m22_pid,s10_m23_pid]
  list_10_3 = [s10_m24_pid,s10_m25_pid,s10_m26_pid,s10_m27_pid,s10_m28_pid,s10_m29_pid,s10_m30_pid,s10_m31_pid]
  list_10   = list_10_0 + list_10_1 + list_10_2 + list_10_3

  # Subordinate 11
  list_11_0 = [s11_m00_pid,s11_m01_pid,s11_m02_pid,s11_m03_pid,s11_m04_pid,s11_m05_pid,s11_m06_pid,s11_m07_pid]
  list_11_1 = [s11_m08_pid,s11_m09_pid,s11_m10_pid,s11_m11_pid,s11_m12_pid,s11_m13_pid,s11_m14_pid,s11_m15_pid]
  list_11_2 = [s11_m16_pid,s11_m17_pid,s11_m18_pid,s11_m19_pid,s11_m20_pid,s11_m21_pid,s11_m22_pid,s11_m23_pid]
  list_11_3 = [s11_m24_pid,s11_m25_pid,s11_m26_pid,s11_m27_pid,s11_m28_pid,s11_m29_pid,s11_m30_pid,s11_m31_pid]
  list_11   = list_11_0 + list_11_1 + list_11_2 + list_11_3

  # Subordinate 12
  list_12_0 = [s12_m00_pid,s12_m01_pid,s12_m02_pid,s12_m03_pid,s12_m04_pid,s12_m05_pid,s12_m06_pid,s12_m07_pid]
  list_12_1 = [s12_m08_pid,s12_m09_pid,s12_m10_pid,s12_m11_pid,s12_m12_pid,s12_m13_pid,s12_m14_pid,s12_m15_pid]
  list_12_2 = [s12_m16_pid,s12_m17_pid,s12_m18_pid,s12_m19_pid,s12_m20_pid,s12_m21_pid,s12_m22_pid,s12_m23_pid]
  list_12_3 = [s12_m24_pid,s12_m25_pid,s12_m26_pid,s12_m27_pid,s12_m28_pid,s12_m29_pid,s12_m30_pid,s12_m31_pid]
  list_12   = list_12_0 + list_12_1 + list_12_2 + list_12_3

  # Subordinate 13
  list_13_0 = [s13_m00_pid,s13_m01_pid,s13_m02_pid,s13_m03_pid,s13_m04_pid,s13_m05_pid,s13_m06_pid,s13_m07_pid]
  list_13_1 = [s13_m08_pid,s13_m09_pid,s13_m10_pid,s13_m11_pid,s13_m12_pid,s13_m13_pid,s13_m14_pid,s13_m15_pid]
  list_13_2 = [s13_m16_pid,s13_m17_pid,s13_m18_pid,s13_m19_pid,s13_m20_pid,s13_m21_pid,s13_m22_pid,s13_m23_pid]
  list_13_3 = [s13_m24_pid,s13_m25_pid,s13_m26_pid,s13_m27_pid,s13_m28_pid,s13_m29_pid,s13_m30_pid,s13_m31_pid]
  list_13   = list_13_0 + list_13_1 + list_13_2 + list_13_3

  # Subordinate 14
  list_14_0 = [s14_m00_pid,s14_m01_pid,s14_m02_pid,s14_m03_pid,s14_m04_pid,s14_m05_pid,s14_m06_pid,s14_m07_pid]
  list_14_1 = [s14_m08_pid,s14_m09_pid,s14_m10_pid,s14_m11_pid,s14_m12_pid,s14_m13_pid,s14_m14_pid,s14_m15_pid]
  list_14_2 = [s14_m16_pid,s14_m17_pid,s14_m18_pid,s14_m19_pid,s14_m20_pid,s14_m21_pid,s14_m22_pid,s14_m23_pid]
  list_14_3 = [s14_m24_pid,s14_m25_pid,s14_m26_pid,s14_m27_pid,s14_m28_pid,s14_m29_pid,s14_m30_pid,s14_m31_pid]
  list_14   = list_14_0 + list_14_1 + list_14_2 + list_14_3

  # Subordinate 15
  list_15_0 = [s15_m00_pid,s15_m01_pid,s15_m02_pid,s15_m03_pid,s15_m04_pid,s15_m05_pid,s15_m06_pid,s15_m07_pid]
  list_15_1 = [s15_m08_pid,s15_m09_pid,s15_m10_pid,s15_m11_pid,s15_m12_pid,s15_m13_pid,s15_m14_pid,s15_m15_pid]
  list_15_2 = [s15_m16_pid,s15_m17_pid,s15_m18_pid,s15_m19_pid,s15_m20_pid,s15_m21_pid,s15_m22_pid,s15_m23_pid]
  list_15_3 = [s15_m24_pid,s15_m25_pid,s15_m26_pid,s15_m27_pid,s15_m28_pid,s15_m29_pid,s15_m30_pid,s15_m31_pid]
  list_15   = list_10_0 + list_15_1 + list_15_2 + list_15_3

  # Subordinate 16
  list_16_0 = [s16_m00_pid,s16_m01_pid,s16_m02_pid,s16_m03_pid,s16_m04_pid,s16_m05_pid,s16_m06_pid,s16_m07_pid]
  list_16_1 = [s16_m08_pid,s16_m09_pid,s16_m10_pid,s16_m11_pid,s16_m12_pid,s16_m13_pid,s16_m14_pid,s16_m15_pid]
  list_16_2 = [s16_m16_pid,s16_m17_pid,s16_m18_pid,s16_m19_pid,s16_m20_pid,s16_m21_pid,s16_m22_pid,s16_m23_pid]
  list_16_3 = [s16_m24_pid,s16_m25_pid,s16_m26_pid,s16_m27_pid,s16_m28_pid,s16_m29_pid,s16_m30_pid,s16_m31_pid]
  list_16   = list_16_0 + list_16_1 + list_16_2 + list_16_3

  # Subordinate 17
  list_17_0 = [s17_m00_pid,s17_m01_pid,s17_m02_pid,s17_m03_pid,s17_m04_pid,s17_m05_pid,s17_m06_pid,s17_m07_pid]
  list_17_1 = [s17_m08_pid,s17_m09_pid,s17_m10_pid,s17_m11_pid,s17_m12_pid,s17_m13_pid,s17_m14_pid,s17_m15_pid]
  list_17_2 = [s17_m16_pid,s17_m17_pid,s17_m18_pid,s17_m19_pid,s17_m20_pid,s17_m21_pid,s17_m22_pid,s17_m23_pid]
  list_17_3 = [s17_m24_pid,s17_m25_pid,s17_m26_pid,s17_m27_pid,s17_m28_pid,s17_m29_pid,s17_m30_pid,s17_m31_pid]
  list_17   = list_17_0 + list_17_1 + list_17_2 + list_17_3

  # Subordinate 18
  list_18_0 = [s18_m00_pid,s18_m01_pid,s18_m02_pid,s18_m03_pid,s18_m04_pid,s18_m05_pid,s18_m06_pid,s18_m07_pid]
  list_18_1 = [s18_m08_pid,s18_m09_pid,s18_m10_pid,s18_m11_pid,s18_m12_pid,s18_m13_pid,s18_m14_pid,s18_m15_pid]
  list_18_2 = [s18_m16_pid,s18_m17_pid,s18_m18_pid,s18_m19_pid,s18_m20_pid,s18_m21_pid,s18_m22_pid,s18_m23_pid]
  list_18_3 = [s18_m24_pid,s18_m25_pid,s18_m26_pid,s18_m27_pid,s18_m28_pid,s18_m29_pid,s18_m30_pid,s18_m31_pid]
  list_18   = list_18_0 + list_18_1 + list_18_2 + list_18_3

  # Subordinate 19
  list_19_0 = [s19_m00_pid,s19_m01_pid,s19_m02_pid,s19_m03_pid,s19_m04_pid,s19_m05_pid,s19_m06_pid,s19_m07_pid]
  list_19_1 = [s19_m08_pid,s19_m09_pid,s19_m10_pid,s19_m11_pid,s19_m12_pid,s19_m13_pid,s19_m14_pid,s19_m15_pid]
  list_19_2 = [s19_m16_pid,s19_m17_pid,s19_m18_pid,s19_m19_pid,s19_m20_pid,s19_m21_pid,s19_m22_pid,s19_m23_pid]
  list_19_3 = [s19_m24_pid,s19_m25_pid,s19_m26_pid,s19_m27_pid,s19_m28_pid,s19_m29_pid,s19_m30_pid,s19_m31_pid]
  list_19   = list_19_0 + list_19_1 + list_19_2 + list_19_3

  # Subordinate 20
  list_20_0 = [s20_m00_pid,s20_m01_pid,s20_m02_pid,s20_m03_pid,s20_m04_pid,s20_m05_pid,s20_m06_pid,s20_m07_pid]
  list_20_1 = [s20_m08_pid,s20_m09_pid,s20_m10_pid,s20_m11_pid,s20_m12_pid,s20_m13_pid,s20_m14_pid,s20_m15_pid]
  list_20_2 = [s20_m16_pid,s20_m17_pid,s20_m18_pid,s20_m19_pid,s20_m20_pid,s20_m21_pid,s20_m22_pid,s20_m23_pid]
  list_20_3 = [s20_m24_pid,s20_m25_pid,s20_m26_pid,s20_m27_pid,s20_m28_pid,s20_m29_pid,s20_m30_pid,s20_m31_pid]
  list_20   = list_20_0 + list_20_1 + list_20_2 + list_20_3

  # Subordinate 21
  list_21_0 = [s21_m00_pid,s21_m01_pid,s21_m02_pid,s21_m03_pid,s21_m04_pid,s21_m05_pid,s21_m06_pid,s21_m07_pid]
  list_21_1 = [s21_m08_pid,s21_m09_pid,s21_m10_pid,s21_m11_pid,s21_m12_pid,s21_m13_pid,s21_m14_pid,s21_m15_pid]
  list_21_2 = [s21_m16_pid,s21_m17_pid,s21_m18_pid,s21_m19_pid,s21_m20_pid,s21_m21_pid,s21_m22_pid,s21_m23_pid]
  list_21_3 = [s21_m24_pid,s21_m25_pid,s21_m26_pid,s21_m27_pid,s21_m28_pid,s21_m29_pid,s21_m30_pid,s21_m31_pid]
  list_21   = list_21_0 + list_21_1 + list_21_2 + list_21_3

  # Subordinate 22
  list_22_0 = [s22_m00_pid,s22_m01_pid,s22_m02_pid,s22_m03_pid,s22_m04_pid,s22_m05_pid,s22_m06_pid,s22_m07_pid]
  list_22_1 = [s22_m08_pid,s22_m09_pid,s22_m10_pid,s22_m11_pid,s22_m12_pid,s22_m13_pid,s22_m14_pid,s22_m15_pid]
  list_22_2 = [s22_m16_pid,s22_m17_pid,s22_m18_pid,s22_m19_pid,s22_m20_pid,s22_m21_pid,s22_m22_pid,s22_m23_pid]
  list_22_3 = [s22_m24_pid,s22_m25_pid,s22_m26_pid,s22_m27_pid,s22_m28_pid,s22_m29_pid,s22_m30_pid,s22_m31_pid]
  list_22   = list_22_0 + list_22_1 + list_22_2 + list_22_3

  # Subordinate 23
  list_23_0 = [s23_m00_pid,s23_m01_pid,s23_m02_pid,s23_m03_pid,s23_m04_pid,s23_m05_pid,s23_m06_pid,s23_m07_pid]
  list_23_1 = [s23_m08_pid,s23_m09_pid,s23_m10_pid,s23_m11_pid,s23_m12_pid,s23_m13_pid,s23_m14_pid,s23_m15_pid]
  list_23_2 = [s23_m16_pid,s23_m17_pid,s23_m18_pid,s23_m19_pid,s23_m20_pid,s23_m21_pid,s23_m22_pid,s23_m23_pid]
  list_23_3 = [s23_m24_pid,s23_m25_pid,s23_m26_pid,s23_m27_pid,s23_m28_pid,s23_m29_pid,s23_m30_pid,s23_m31_pid]
  list_23   = list_23_0 + list_23_1 + list_23_2 + list_23_3

  # Subordinate 24
  list_24_0 = [s24_m00_pid,s24_m01_pid,s24_m02_pid,s24_m03_pid,s24_m04_pid,s24_m05_pid,s24_m06_pid,s24_m07_pid]
  list_24_1 = [s24_m08_pid,s24_m09_pid,s24_m10_pid,s24_m11_pid,s24_m12_pid,s24_m13_pid,s24_m14_pid,s24_m15_pid]
  list_24_2 = [s24_m16_pid,s24_m17_pid,s24_m18_pid,s24_m19_pid,s24_m20_pid,s24_m21_pid,s24_m22_pid,s24_m23_pid]
  list_24_3 = [s24_m24_pid,s24_m25_pid,s24_m26_pid,s24_m27_pid,s24_m28_pid,s24_m29_pid,s24_m30_pid,s24_m31_pid]
  list_24   = list_24_0 + list_24_1 + list_24_2 + list_24_3

  # Subordinate 25
  list_25_0 = [s25_m00_pid,s25_m01_pid,s25_m02_pid,s25_m03_pid,s25_m04_pid,s25_m05_pid,s25_m06_pid,s25_m07_pid]
  list_25_1 = [s25_m08_pid,s25_m09_pid,s25_m10_pid,s25_m11_pid,s25_m12_pid,s25_m13_pid,s25_m14_pid,s25_m15_pid]
  list_25_2 = [s25_m16_pid,s25_m17_pid,s25_m18_pid,s25_m19_pid,s25_m20_pid,s25_m21_pid,s25_m22_pid,s25_m23_pid]
  list_25_3 = [s25_m24_pid,s25_m25_pid,s25_m26_pid,s25_m27_pid,s25_m28_pid,s25_m29_pid,s25_m30_pid,s25_m31_pid]
  list_25   = list_25_0 + list_25_1 + list_25_2 + list_25_3

  # Subordinate 26
  list_26_0 = [s26_m00_pid,s26_m01_pid,s26_m02_pid,s26_m03_pid,s26_m04_pid,s26_m05_pid,s26_m06_pid,s26_m07_pid]
  list_26_1 = [s26_m08_pid,s26_m09_pid,s26_m10_pid,s26_m11_pid,s26_m12_pid,s26_m13_pid,s26_m14_pid,s26_m15_pid]
  list_26_2 = [s26_m16_pid,s26_m17_pid,s26_m18_pid,s26_m19_pid,s26_m20_pid,s26_m21_pid,s26_m22_pid,s26_m23_pid]
  list_26_3 = [s26_m24_pid,s26_m25_pid,s26_m26_pid,s26_m27_pid,s26_m28_pid,s26_m29_pid,s26_m30_pid,s26_m31_pid]
  list_26   = list_26_0 + list_26_1 + list_26_2 + list_26_3

  # Subordinate 27
  list_27_0 = [s27_m00_pid,s27_m01_pid,s27_m02_pid,s27_m03_pid,s27_m04_pid,s27_m05_pid,s27_m06_pid,s27_m07_pid]
  list_27_1 = [s27_m08_pid,s27_m09_pid,s27_m10_pid,s27_m11_pid,s27_m12_pid,s27_m13_pid,s27_m14_pid,s27_m15_pid]
  list_27_2 = [s27_m16_pid,s27_m17_pid,s27_m18_pid,s27_m19_pid,s27_m20_pid,s27_m21_pid,s27_m22_pid,s27_m23_pid]
  list_27_3 = [s27_m24_pid,s27_m25_pid,s27_m26_pid,s27_m27_pid,s27_m28_pid,s27_m29_pid,s27_m30_pid,s27_m31_pid]
  list_27   = list_27_0 + list_27_1 + list_27_2 + list_27_3

  # Subordinate 28
  list_28_0 = [s28_m00_pid,s28_m01_pid,s28_m02_pid,s28_m03_pid,s28_m04_pid,s28_m05_pid,s28_m06_pid,s28_m07_pid]
  list_28_1 = [s28_m08_pid,s28_m09_pid,s28_m10_pid,s28_m11_pid,s28_m12_pid,s28_m13_pid,s28_m14_pid,s28_m15_pid]
  list_28_2 = [s28_m16_pid,s28_m17_pid,s28_m18_pid,s28_m19_pid,s28_m20_pid,s28_m21_pid,s28_m22_pid,s28_m23_pid]
  list_28_3 = [s28_m24_pid,s28_m25_pid,s28_m26_pid,s28_m27_pid,s28_m28_pid,s28_m29_pid,s28_m30_pid,s28_m31_pid]
  list_28   = list_28_0 + list_28_1 + list_28_2 + list_28_3

  # Subordinate 29
  list_29_0 = [s29_m00_pid,s29_m01_pid,s29_m02_pid,s29_m03_pid,s29_m04_pid,s29_m05_pid,s29_m06_pid,s29_m07_pid]
  list_29_1 = [s29_m08_pid,s29_m09_pid,s29_m10_pid,s29_m11_pid,s29_m12_pid,s29_m13_pid,s29_m14_pid,s29_m15_pid]
  list_29_2 = [s29_m16_pid,s29_m17_pid,s29_m18_pid,s29_m19_pid,s29_m20_pid,s29_m21_pid,s29_m22_pid,s29_m23_pid]
  list_29_3 = [s29_m24_pid,s29_m25_pid,s29_m26_pid,s29_m27_pid,s29_m28_pid,s29_m29_pid,s29_m30_pid,s29_m31_pid]
  list_29   = list_29_0 + list_29_1 + list_29_2 + list_29_3

  # Subordinate 30
  list_30_0 = [s30_m00_pid,s30_m01_pid,s30_m02_pid,s30_m03_pid,s30_m04_pid,s30_m05_pid,s30_m06_pid,s30_m07_pid]
  list_30_1 = [s30_m08_pid,s30_m09_pid,s30_m10_pid,s30_m11_pid,s30_m12_pid,s30_m13_pid,s30_m14_pid,s30_m15_pid]
  list_30_2 = [s30_m16_pid,s30_m17_pid,s30_m18_pid,s30_m19_pid,s30_m20_pid,s30_m21_pid,s30_m22_pid,s30_m23_pid]
  list_30_3 = [s30_m24_pid,s30_m25_pid,s30_m26_pid,s30_m27_pid,s30_m28_pid,s30_m29_pid,s30_m30_pid,s30_m31_pid]
  list_30   = list_30_0 + list_30_1 + list_30_2 + list_30_3

  # Subordinate 31
  list_31_0 = [s31_m00_pid,s31_m01_pid,s31_m02_pid,s31_m03_pid,s31_m04_pid,s31_m05_pid,s31_m06_pid,s31_m07_pid]
  list_31_1 = [s31_m08_pid,s31_m09_pid,s31_m10_pid,s31_m11_pid,s31_m12_pid,s31_m13_pid,s31_m14_pid,s31_m15_pid]
  list_31_2 = [s31_m16_pid,s31_m17_pid,s31_m18_pid,s31_m19_pid,s31_m20_pid,s31_m21_pid,s31_m22_pid,s31_m23_pid]
  list_31_3 = [s31_m24_pid,s31_m25_pid,s31_m26_pid,s31_m27_pid,s31_m28_pid,s31_m29_pid,s31_m30_pid,s31_m31_pid]
  list_31   = list_10_0 + list_31_1 + list_31_2 + list_31_3

  if (num == 0):
    ret = list_0
  elif (num == 1):
    ret = list_1
  elif (num == 2):
    ret = list_2
  elif (num == 3):
    ret = list_3
  elif (num == 4):
    ret = list_4
  elif (num == 5):
    ret = list_5
  elif (num == 6):
    ret = list_6
  elif (num == 7):
    ret = list_7
  elif (num == 8):
    ret = list_8
  elif (num == 9):
    ret = list_9
  elif (num == 10):
    ret = list_10
  elif (num == 11):
    ret = list_11
  elif (num == 12):
    ret = list_12
  elif (num == 13):
    ret = list_13
  elif (num == 14):
    ret = list_14
  elif (num == 15):
    ret = list_15
  elif (num == 16):
    ret = list_16
  elif (num == 17):
    ret = list_17
  elif (num == 18):
    ret = list_18
  elif (num == 19):
    ret = list_19
  elif (num == 20):
    ret = list_20
  elif (num == 21):
    ret = list_21
  elif (num == 22):
    ret = list_22
  elif (num == 23):
    ret = list_23
  elif (num == 24):
    ret = list_24
  elif (num == 25):
    ret = list_25
  elif (num == 26):
    ret = list_26
  elif (num == 27):
    ret = list_27
  elif (num == 28):
    ret = list_28
  elif (num == 29):
    ret = list_29
  elif (num == 30):
    ret = list_30
  elif (num == 31):
    ret = list_31

  return ret

# ------------------------------------------------------------------------------
# External Functions
# ------------------------------------------------------------------------------
def ext_clog2(val):

  if (val == 0):
    ret = 1
  else:
    ret = (int(math.log10(val)/math.log10(2))) + 1

  return ret

def ext_check_address_conflict(addr, port_num, frag_num, param_name):
  ret = 1
  # Only perform the DRC when all base address and range inputs are valid hex value
  if ((base_addr_list_ok == 1) and (max_addr_list_ok == 1)):
    if ((port_num < TOTAL_SLAVE_CNT) and (frag_num < fragment_list[port_num])):
      for y in range(0, TOTAL_SLAVE_CNT):
        for x in range(0, fragment_list[y]):
          # Do not check for conflict with self
          if ((y != port_num) or (x != frag_num)):
            if ((addr >= base_addr_list[y][x]) and (addr <= max_addr_list[y][x])):
              ret = 0
              PluginUtil.post_error('Subordinate %d Fragment %d %s is in conflict with Subordinate %d Fragment %d' % (port_num, frag_num, param_name, y, x))
  return ret

# the purpose is only to set the values of fragment_list
def ext_frag_num_drc(port_num, slv_fragment_num):
  global fragment_list
  fragment_list[port_num] = slv_fragment_num
  return 1

def ext_base_addr_drc(baddr, range_s, width, port_num, frag_num):
  ret = 1
  if (int_check_hex_val(baddr) == 1):
    ret = 0
    PluginUtil.post_error('Address format should be in hexadecimal format.')
  else:
    baddr_long   = (int(baddr,16))
    if (baddr_long == 0):
      baddr_width = 0
    else:
      baddr_width = ext_clog2(baddr_long)
      if ((baddr_width > width) and (port_num < TOTAL_SLAVE_CNT) and (frag_num < fragment_list[port_num])):
        ret = 0
        PluginUtil.post_error('Input Address Width (%d) should be within the range of Manager Address Width (%d).' % (baddr_width, width))
  if ((ret == 1) and (int_check_hex_val(range_s) == 0)):
    range = int(range_s, 16)
    baddr_int = int(baddr_long)
    if ((baddr_int % range) != 0):
      PluginUtil.post_error('Subordinate %d Fragment %d Base Address (0x%08x) must be divisible by its Address Range (0x%x)' % (port_num, frag_num, baddr_int, range))
      ret = 0
    else:
      global base_addr_list
      base_addr_list[port_num][frag_num] = baddr_int
      ret = ext_check_address_conflict(baddr_int, port_num, frag_num, "Base Address")
  else:
    ret = 0
  return ret

def remove_extra_leading_zeros(baddr):
  new_baddr = baddr.lstrip('0')
  length    = len(new_baddr)
  max_len   = M_ADDR_WIDTH // 4
  if ((M_ADDR_WIDTH % 4) != 0):
    max_len += 1
  if (length < max_len):
    diff      = max_len - length
    for i in range(0, diff):
      new_baddr = '0'+new_baddr
  return new_baddr

def ext_actual_base_addr(baddr0, baddr1, baddr2, baddr3, baddr4, baddr5, baddr6, baddr7, fragments):
  baddr0_i = remove_extra_leading_zeros(baddr0)
  baddr1_i = remove_extra_leading_zeros(baddr1)
  baddr2_i = remove_extra_leading_zeros(baddr2)
  baddr3_i = remove_extra_leading_zeros(baddr3)
  baddr4_i = remove_extra_leading_zeros(baddr4)
  baddr5_i = remove_extra_leading_zeros(baddr5)
  baddr6_i = remove_extra_leading_zeros(baddr6)
  baddr7_i = remove_extra_leading_zeros(baddr7)

  list = [baddr0_i,baddr1_i,baddr2_i,baddr3_i,baddr4_i,baddr5_i,baddr6_i,baddr7_i]

  red_list = list[:fragments]
  mod_list = []

  for char in reversed(red_list):
    line = "32"+"'h"+str(char)
    mod_list.append(line)

  conv_list = ','.join(mod_list)
  if (fragments == 1):
    ret = conv_list
  else:
    ret = '{'+conv_list+'}'

  return ret

def ext_addr_range_drc(range, baddr, port_num, frag_num):
  ret          = 1
  max_addr_int = 0
  if (int_check_hex_val(range) == 1):
    ret = 0
    PluginUtil.post_error('Address Range format should be in hexadecimal format.')
  else:
    range_int = (int(range,16))
    addrlog2  = math.log(range_int, 2)
    # first 10-bits should be all 1's
    if ((range_int) < 1024):
      ret = 0
      PluginUtil.post_error('Minimum Address Range should be 1KB.')
    elif ((addrlog2 % 1) != 0):
      PluginUtil.post_error('Address Range should be power of 2.')
    elif (int_check_hex_val(baddr) == 0):
      baddr_int    = (int(baddr,16))
      max_addr_int = baddr_int + range_int -1
      range_width  = ext_clog2(max_addr_int)

      if ((range_width > M_ADDR_WIDTH) and (port_num < TOTAL_SLAVE_CNT) and (frag_num < fragment_list[port_num])):
        ret = 0
        PluginUtil.post_error('Bit width of Base Address + Range (%d) - 1 should be within the range of Manager Address Width (%d).' % (range_width, M_ADDR_WIDTH))
    else:
      ret = 0
  if (ret == 1):
    global max_addr_list
    max_addr_list[port_num][frag_num] = max_addr_int
    ret = ext_check_address_conflict(max_addr_int, port_num, frag_num, "End Address")
  return ret

def ext_arb_scheme_options():

  return [ ("Round Robin", "3\'d0"),
           ("Fixed Priority", "3\'d1")
	     ]

# This function is unneeded since the "Weighted Round Robin" unsupported option is
# removed, no DRC is needed anymore for the "Arbiter Scheme" option with this removal.
# def ext_arb_scheme_drc(scheme):
   # if(scheme == "3\'d2"):
       # PluginUtil.post_error('Weighted Round Robin is currently not supported')
       # return 0
   # else:
       # return 1

def ext_prio_idx_drc(num, idx):

  list = int_get_prio_idx_list(num)
  val  = list[idx]

  del list[idx]

  ret = 1
  if ((val not in list) or (val == 0)):
    ret = 1
  else:
    ret = 0
    if (val >= TOTAL_MASTER_CNT):
      PluginUtil.post_error('Priority index should be less than number of Managers.')
    else:
      PluginUtil.post_error('Priority index should be unique for each Manager.')

  return ret

def ext_actual_prio_list(num, width, max):

  list = int_get_prio_idx_list(num)

  red_list = list[:max]
  mod_list = []

  for char in reversed(red_list):
    line = str(width)+"'d"+str(char)
    mod_list.append(line)

  conv_list = ','.join(mod_list)
  if (max == 1):
    ret = conv_list
  else:
    ret = '{'+conv_list+'}'

  return ret

def ext_check_master_range(num):

  if (TOTAL_MASTER_CNT >= num):
    ret = 1
  else:
    ret = 0

  return ret

def ext_check_slave_range(num):

  if (TOTAL_SLAVE_CNT >= num):
    ret = 1
  else:
    ret = 0

  return ret

def ext_get_port_range(num, width):

  return ((width*(num+1))-1,(width*num))

def ext_calc_total_slave_range():

  if (TOTAL_MASTER_CNT == 1):
    ret = range(2,33)
  else:
    ret = range(1,33)

  return ret


# ==============================================================================
# plugin.py
# ==============================================================================

# Testing purpose
#ext_base_addr_drc(baddr, width, port_num, frag_num)

#for y in range(0, 32):
#  sys.stdout.write("\n")
#  for x in range(0, 8):
#    sys.stdout.write("%05x " % base_addr_list[y][x])

