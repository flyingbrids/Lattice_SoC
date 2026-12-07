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

# ------------------------------------------------------------------------------
# Classes
# ------------------------------------------------------------------------------

# GLobal Variables 
base_addr_list    = [0 for x in range(32)]
base_addr_list_ok = 1
max_addr_list     = [0 for x in range(32)]
max_addr_list_ok  = 1

#initialize
#for x in range(0, 32):
#  base_addr_list[x] = 1024*x
#  max_addr_list[x]  = base_addr_list[x] + 1023


# ------------------------------------------------------------------------------
# Internal Functions
# ------------------------------------------------------------------------------
#def int_str_to_list(val):
#
#  list = []
#  ret  = 0
#
#  for char in val:
#    list += char
#
#  return list
#
#def int_check_hex_val(val):
#
#  list = int_str_to_list(val.upper())
#  ret  = 0
#  for char in list:
#    if (char not in ['0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F']):
#      ret = 1
#      break
#
#  return ret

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
  str_len = len(val)
  for i1 in range(0, str_len):
    ch = val[i1].capitalize()
    if (convToDec(ch)==16):
      ret = 1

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
  
base_addr_list[0]  = get_baddr_val(s0_baddr)
base_addr_list[1]  = get_baddr_val(s1_baddr)
base_addr_list[2]  = get_baddr_val(s2_baddr)
base_addr_list[3]  = get_baddr_val(s3_baddr)
base_addr_list[4]  = get_baddr_val(s4_baddr)
base_addr_list[5]  = get_baddr_val(s5_baddr)
base_addr_list[6]  = get_baddr_val(s6_baddr)
base_addr_list[7]  = get_baddr_val(s7_baddr)
base_addr_list[8]  = get_baddr_val(s8_baddr)
base_addr_list[9]  = get_baddr_val(s9_baddr)
base_addr_list[10] = get_baddr_val(s10_baddr)
base_addr_list[11] = get_baddr_val(s11_baddr)
base_addr_list[12] = get_baddr_val(s12_baddr)
base_addr_list[13] = get_baddr_val(s13_baddr)
base_addr_list[14] = get_baddr_val(s14_baddr)
base_addr_list[15] = get_baddr_val(s15_baddr)
base_addr_list[16] = get_baddr_val(s16_baddr)
base_addr_list[17] = get_baddr_val(s17_baddr)
base_addr_list[18] = get_baddr_val(s18_baddr)
base_addr_list[19] = get_baddr_val(s19_baddr)
base_addr_list[20] = get_baddr_val(s20_baddr)
base_addr_list[21] = get_baddr_val(s21_baddr)
base_addr_list[22] = get_baddr_val(s22_baddr)
base_addr_list[23] = get_baddr_val(s23_baddr)
base_addr_list[24] = get_baddr_val(s24_baddr)
base_addr_list[25] = get_baddr_val(s25_baddr)
base_addr_list[26] = get_baddr_val(s26_baddr)
base_addr_list[27] = get_baddr_val(s27_baddr)
base_addr_list[28] = get_baddr_val(s28_baddr)
base_addr_list[29] = get_baddr_val(s29_baddr)
base_addr_list[30] = get_baddr_val(s30_baddr)
base_addr_list[31] = get_baddr_val(s31_baddr)
max_addr_list[0]   = get_max_addr_val(base_addr_list[0],s0_addr_range)
max_addr_list[1]   = get_max_addr_val(base_addr_list[1],s1_addr_range)
max_addr_list[2]   = get_max_addr_val(base_addr_list[2],s2_addr_range)
max_addr_list[3]   = get_max_addr_val(base_addr_list[3],s3_addr_range)
max_addr_list[4]   = get_max_addr_val(base_addr_list[4],s4_addr_range)
max_addr_list[5]   = get_max_addr_val(base_addr_list[5],s5_addr_range)
max_addr_list[6]   = get_max_addr_val(base_addr_list[6],s6_addr_range)
max_addr_list[7]   = get_max_addr_val(base_addr_list[7],s7_addr_range)
max_addr_list[8]   = get_max_addr_val(base_addr_list[8],s8_addr_range)
max_addr_list[9]   = get_max_addr_val(base_addr_list[9],s9_addr_range)
max_addr_list[10]  = get_max_addr_val(base_addr_list[10],s10_addr_range)
max_addr_list[11]  = get_max_addr_val(base_addr_list[11],s11_addr_range)
max_addr_list[12]  = get_max_addr_val(base_addr_list[12],s12_addr_range)
max_addr_list[13]  = get_max_addr_val(base_addr_list[13],s13_addr_range)
max_addr_list[14]  = get_max_addr_val(base_addr_list[14],s14_addr_range)
max_addr_list[15]  = get_max_addr_val(base_addr_list[15],s15_addr_range)
max_addr_list[16]  = get_max_addr_val(base_addr_list[16],s16_addr_range)
max_addr_list[17]  = get_max_addr_val(base_addr_list[17],s17_addr_range)
max_addr_list[18]  = get_max_addr_val(base_addr_list[18],s18_addr_range)
max_addr_list[19]  = get_max_addr_val(base_addr_list[19],s19_addr_range)
max_addr_list[20]  = get_max_addr_val(base_addr_list[20],s20_addr_range)
max_addr_list[21]  = get_max_addr_val(base_addr_list[21],s21_addr_range)
max_addr_list[22]  = get_max_addr_val(base_addr_list[22],s22_addr_range)
max_addr_list[23]  = get_max_addr_val(base_addr_list[23],s23_addr_range)
max_addr_list[24]  = get_max_addr_val(base_addr_list[24],s24_addr_range)
max_addr_list[25]  = get_max_addr_val(base_addr_list[25],s25_addr_range)
max_addr_list[26]  = get_max_addr_val(base_addr_list[26],s26_addr_range)
max_addr_list[27]  = get_max_addr_val(base_addr_list[27],s27_addr_range)
max_addr_list[28]  = get_max_addr_val(base_addr_list[28],s28_addr_range)
max_addr_list[29]  = get_max_addr_val(base_addr_list[29],s29_addr_range)
max_addr_list[30]  = get_max_addr_val(base_addr_list[30],s30_addr_range)
max_addr_list[31]  = get_max_addr_val(base_addr_list[31],s31_addr_range)
  

def int_get_prio_idx_list(num):

  # Completer 0
  list_0_0 = [s_m00_pid,s_m01_pid,s_m02_pid,s_m03_pid,s_m04_pid,s_m05_pid,s_m06_pid,s_m07_pid]
  list_0_1 = [s_m08_pid,s_m09_pid,s_m10_pid,s_m11_pid,s_m12_pid,s_m13_pid,s_m14_pid,s_m15_pid]
  list_0_2 = [s_m16_pid,s_m17_pid,s_m18_pid,s_m19_pid,s_m20_pid,s_m21_pid,s_m22_pid,s_m23_pid]
  list_0_3 = [s_m24_pid,s_m25_pid,s_m26_pid,s_m27_pid,s_m28_pid,s_m29_pid,s_m30_pid,s_m31_pid]
  list_0   = list_0_0 + list_0_1 + list_0_2 + list_0_3

  ret = list_0

  return ret

#def int_get_max_burst_cnt_list(num):
#
#  # Completer
#  list_0_0 = [s_m00_mbc,s_m01_mbc,s_m02_mbc,s_m03_mbc,s_m04_mbc,s_m05_mbc,s_m06_mbc,s_m07_mbc]
#  list_0_1 = [s_m08_mbc,s_m09_mbc,s_m10_mbc,s_m11_mbc,s_m12_mbc,s_m13_mbc,s_m14_mbc,s_m15_mbc]
#  list_0_2 = [s_m16_mbc,s_m17_mbc,s_m18_mbc,s_m19_mbc,s_m20_mbc,s_m21_mbc,s_m22_mbc,s_m23_mbc]
#  list_0_3 = [s_m24_mbc,s_m25_mbc,s_m26_mbc,s_m27_mbc,s_m28_mbc,s_m29_mbc,s_m30_mbc,s_m31_mbc]
#  list_0   = list_0_0 + list_0_1 + list_0_2 + list_0_3
#
#  ret = list_0
#
#  return ret

# ------------------------------------------------------------------------------
# External Functions
# ------------------------------------------------------------------------------
def ext_clog2(val):

  ret = (int(math.log10(val)/math.log10(2))) + 1

  return ret

  
def ext_check_address_conflict(addr, port_num, param_name):
  ret = 1
  if (port_num < TOTAL_SLAVE_CNT):
    for x in range(0, TOTAL_SLAVE_CNT):
      # Do not check for conflict with self
      if (x != port_num):
        if ((addr >= base_addr_list[x]) and (addr <= max_addr_list[x])):
          ret = 0
          PluginUtil.post_error('Completer %d %s is in conflict with Completer %d' % (port_num, param_name, x))
  return ret

  
def ext_base_addr_drc(baddr, range_s, width, port_num):
  global base_addr_list
  ret          = 1
  if (int_check_hex_val(baddr)):
    ret = 0
    PluginUtil.post_error('Address format should be in hexadecimal format.')
  else:
    baddr_int   = (int(baddr,16))
    if (baddr_int == 0):
      baddr_width = 0
    else:
      baddr_width = ext_clog2(baddr_int)
      if ((baddr_width > width) and (port_num < TOTAL_SLAVE_CNT)):
        ret = 0
        PluginUtil.post_error('Input Address Width (%d) should be within the range of Requestor Address Width (%d).' % (baddr_width, width))
        
  if ((ret == 1) and (int_check_hex_val(range_s) == 0)):
    range = int(range_s, 16)
    
    if ((baddr_int % range) != 0):
      PluginUtil.post_error('Completer %d Base Address (0x%08x) must be divisible by its Address Range (0x%x)' % (port_num, baddr_int, range))
      ret = 0;
    else:
      base_addr_list[port_num] = baddr_int
      ret = ext_check_address_conflict(baddr_int, port_num, "Base Address")
  return ret

def ext_actual_base_addr(baddr0, baddr1, baddr2, baddr3, baddr4, baddr5, baddr6, baddr7, fragments):

  list = [baddr0,baddr1,baddr2,baddr3,baddr4,baddr5,baddr6,baddr7]
  
  red_list = list[:fragments]
  mod_list = []

  for char in reversed(red_list):
    line = "32"+"'d"+str(char)
    mod_list.append(line)

  conv_list = ','.join(mod_list)
  if (fragments == 1):
    ret = conv_list
  else:
    ret = '{'+conv_list+'}'

  return ret

def ext_addr_range_drc(range, baddr, port_num):
  global max_addr_list
  range_int    = 1024
  max_addr_int = 1024
  ret          = 1
  if (int_check_hex_val(range) == 1):
    ret = 0
    PluginUtil.post_error('Address Range format should be in hexadecimal format.')
  else:
    range_int = (int(range,16))
    # first 10-bits should be all 1's
    if (range_int < 1024):
      ret = 0
      PluginUtil.post_error('Minimum address range should be 1KB.')
    elif (int_check_hex_val(baddr) == 0):
      baddr_int    = (int(baddr,16))
      max_addr_int = baddr_int + range_int - 1
      range_width  = ext_clog2(range_int)
      if ((range_width > M_ADDR_WIDTH) and (port_num < TOTAL_SLAVE_CNT)):
        ret = 0
        PluginUtil.post_error('Bit width of Base Address + Range (%d) - 1 should be within the range of Requestor Address Width (%d).' % (range_width, M_ADDR_WIDTH))
    else:
      ret = 0
  if (ret == 1):
    max_addr_list[port_num] = max_addr_int
    ret = ext_check_address_conflict(max_addr_int, port_num, "End Address")
  return ret
 
# This function is unneeded since the "Weighted Round Robin" unsupported option is
# removed, no DRC is needed anymore for the "Arbiter Scheme" option with this removal.
# def ext_arb_scheme_drc(scheme):
   # if(scheme == "3\'d2"):
       # PluginUtil.post_error('Weighted Round Robin is currently not supported')
       # return 0
   # else:
       # return 1  
  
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
  
def ext_append_hex_prefix(addr, addr_width):
  prefix = "%d\'h" % addr_width
  hex_addr = prefix + remove_extra_leading_zeros(addr)
  return hex_addr


def ext_arb_scheme_options():

  return [ ("Round Robin", "3\'d0"),
           ("Fixed Priority", "3\'d1")
	     ]

def ext_prio_idx_drc(num, idx):

  list = int_get_prio_idx_list(num)
  val  = list[idx]

  del list[idx]

  ret = 1
  if ((val not in list) or (val == 0)):
    ret = 1
  else:
    ret = 0
    if (val > TOTAL_MASTER_CNT):
      PluginUtil.post_error('Priority index should be less than or equal to the number of Requestors.')
    else:
      PluginUtil.post_error('Priority index should be unique for each Requestor.')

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

def ext_actual_max_burst_cnt_list(num, width, max):

  list = int_get_max_burst_cnt_list(num)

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
