// =============================================================================
// >>>>>>>>>>>>>>>>>>>>>>>>> COPYRIGHT NOTICE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
// -----------------------------------------------------------------------------
//   Copyright (c) 2019 by Lattice Semiconductor Corporation
//   ALL RIGHTS RESERVED
// -----------------------------------------------------------------------------

//   Permission:

//      Lattice SG Pte. Ltd. grants permission to use this code
//      pursuant to the terms of the Lattice Reference Design License Agreement.


//   Disclaimer:

//      This VHDL or Verilog source code is intended as a design reference
//      which illustrates how these types of functions can be implemented.
//      It is the user's responsibility to verify their design for
//      consistency and functionality through the use of formal
//      verification methods.  Lattice provides no warranty
//      regarding the use or functionality of this code.

// -----------------------------------------------------------------------------

//                  Lattice SG Pte. Ltd.
//                  101 Thomson Road, United Square #07-02
//                  Singapore 307591


//                  TEL: 1-800-Lattice (USA and Canada)
//                       +65-6631-2000 (Singapore)
//                       +1-503-268-8001 (other locations)

//                  web: http://www.latticesemi.com/
//                  email: techsupport@latticesemi.com

// -----------------------------------------------------------------------------

// =============================================================================
//                         FILE DETAILS
// Project               :
// File                  : ahbl_int_top.v
// Title                 :
// Dependencies          : 1.
//                       : 2.
// Description           :
// =============================================================================
//                        REVISION HISTORY
// Version               : 1.0.0
// Author(s)             :
// Mod. Date             :
// Changes Made          : Initial release.
// =============================================================================

`ifndef AHBL_INT_TOP
`define AHBL_INT_TOP

`timescale 1 ns / 1 ps

`include "lscc_ahbl_master_dummy.v"
`include "lscc_ahbl_slave_dummy.v"

module ahbl_int_top (
input                 ahbl_hclk_i        ,
input                 ahbl_hresetn_i     ,

input  [3-1:0] ahbl_mstr_dummy_in ,
output [3-1:0] ahbl_mstr_dummy_out,
input  [3-1:0]  ahbl_slv_dummy_in  ,
output [3-1:0]  ahbl_slv_dummy_out
);

`include "dut_params.v"

generate

// Instantiating Dummy Masters
if (TOTAL_MASTER_CNT > 0) begin : mst_00
  wire                    ahbl_s00_hsel_slv_i     ;
  wire                    ahbl_s00_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s00_haddr_slv_i    ;
  wire [2:0]              ahbl_s00_hburst_slv_i   ;
  wire [2:0]              ahbl_s00_hsize_slv_i    ;
  wire                    ahbl_s00_hmastlock_slv_i;
  wire [3:0]              ahbl_s00_hprot_slv_i    ;
  wire [1:0]              ahbl_s00_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s00_hwdata_slv_i   ;
  wire                    ahbl_s00_hwrite_slv_i   ;
  wire                    ahbl_s00_hreadyout_slv_o;
  wire                    ahbl_s00_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s00_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_00 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s00_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s00_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s00_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s00_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s00_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s00_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s00_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s00_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s00_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s00_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s00_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s00_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s00_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[0]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[0]  ));
end

if (TOTAL_MASTER_CNT > 1) begin : mst_01
  wire                    ahbl_s01_hsel_slv_i     ;
  wire                    ahbl_s01_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s01_haddr_slv_i    ;
  wire [2:0]              ahbl_s01_hburst_slv_i   ;
  wire [2:0]              ahbl_s01_hsize_slv_i    ;
  wire                    ahbl_s01_hmastlock_slv_i;
  wire [3:0]              ahbl_s01_hprot_slv_i    ;
  wire [1:0]              ahbl_s01_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s01_hwdata_slv_i   ;
  wire                    ahbl_s01_hwrite_slv_i   ;
  wire                    ahbl_s01_hreadyout_slv_o;
  wire                    ahbl_s01_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s01_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_01 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s01_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s01_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s01_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s01_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s01_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s01_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s01_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s01_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s01_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s01_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s01_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s01_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s01_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[1]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[1]  ));
end

if (TOTAL_MASTER_CNT > 2) begin : mst_02
  wire                    ahbl_s02_hsel_slv_i     ;
  wire                    ahbl_s02_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s02_haddr_slv_i    ;
  wire [2:0]              ahbl_s02_hburst_slv_i   ;
  wire [2:0]              ahbl_s02_hsize_slv_i    ;
  wire                    ahbl_s02_hmastlock_slv_i;
  wire [3:0]              ahbl_s02_hprot_slv_i    ;
  wire [1:0]              ahbl_s02_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s02_hwdata_slv_i   ;
  wire                    ahbl_s02_hwrite_slv_i   ;
  wire                    ahbl_s02_hreadyout_slv_o;
  wire                    ahbl_s02_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s02_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_02 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s02_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s02_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s02_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s02_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s02_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s02_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s02_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s02_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s02_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s02_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s02_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s02_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s02_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[2]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[2]  ));
end

if (TOTAL_MASTER_CNT > 3) begin : mst_03
  wire                    ahbl_s03_hsel_slv_i     ;
  wire                    ahbl_s03_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s03_haddr_slv_i    ;
  wire [2:0]              ahbl_s03_hburst_slv_i   ;
  wire [2:0]              ahbl_s03_hsize_slv_i    ;
  wire                    ahbl_s03_hmastlock_slv_i;
  wire [3:0]              ahbl_s03_hprot_slv_i    ;
  wire [1:0]              ahbl_s03_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s03_hwdata_slv_i   ;
  wire                    ahbl_s03_hwrite_slv_i   ;
  wire                    ahbl_s03_hreadyout_slv_o;
  wire                    ahbl_s03_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s03_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_03 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s03_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s03_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s03_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s03_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s03_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s03_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s03_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s03_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s03_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s03_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s03_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s03_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s03_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[3]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[3]  ));
end

if (TOTAL_MASTER_CNT > 4) begin : mst_04
  wire                    ahbl_s04_hsel_slv_i     ;
  wire                    ahbl_s04_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s04_haddr_slv_i    ;
  wire [2:0]              ahbl_s04_hburst_slv_i   ;
  wire [2:0]              ahbl_s04_hsize_slv_i    ;
  wire                    ahbl_s04_hmastlock_slv_i;
  wire [3:0]              ahbl_s04_hprot_slv_i    ;
  wire [1:0]              ahbl_s04_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s04_hwdata_slv_i   ;
  wire                    ahbl_s04_hwrite_slv_i   ;
  wire                    ahbl_s04_hreadyout_slv_o;
  wire                    ahbl_s04_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s04_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_04 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s04_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s04_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s04_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s04_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s04_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s04_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s04_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s04_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s04_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s04_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s04_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s04_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s04_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[4]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[4]  ));
end

if (TOTAL_MASTER_CNT > 5) begin : mst_05
  wire                    ahbl_s05_hsel_slv_i     ;
  wire                    ahbl_s05_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s05_haddr_slv_i    ;
  wire [2:0]              ahbl_s05_hburst_slv_i   ;
  wire [2:0]              ahbl_s05_hsize_slv_i    ;
  wire                    ahbl_s05_hmastlock_slv_i;
  wire [3:0]              ahbl_s05_hprot_slv_i    ;
  wire [1:0]              ahbl_s05_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s05_hwdata_slv_i   ;
  wire                    ahbl_s05_hwrite_slv_i   ;
  wire                    ahbl_s05_hreadyout_slv_o;
  wire                    ahbl_s05_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s05_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_05 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s05_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s05_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s05_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s05_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s05_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s05_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s05_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s05_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s05_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s05_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s05_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s05_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s05_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[5]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[5]  ));
end

if (TOTAL_MASTER_CNT > 6) begin : mst_06
  wire                    ahbl_s06_hsel_slv_i     ;
  wire                    ahbl_s06_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s06_haddr_slv_i    ;
  wire [2:0]              ahbl_s06_hburst_slv_i   ;
  wire [2:0]              ahbl_s06_hsize_slv_i    ;
  wire                    ahbl_s06_hmastlock_slv_i;
  wire [3:0]              ahbl_s06_hprot_slv_i    ;
  wire [1:0]              ahbl_s06_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s06_hwdata_slv_i   ;
  wire                    ahbl_s06_hwrite_slv_i   ;
  wire                    ahbl_s06_hreadyout_slv_o;
  wire                    ahbl_s06_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s06_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_06 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s06_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s06_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s06_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s06_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s06_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s06_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s06_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s06_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s06_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s06_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s06_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s06_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s06_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[6]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[6]  ));
end

if (TOTAL_MASTER_CNT > 7) begin : mst_07
  wire                    ahbl_s07_hsel_slv_i     ;
  wire                    ahbl_s07_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s07_haddr_slv_i    ;
  wire [2:0]              ahbl_s07_hburst_slv_i   ;
  wire [2:0]              ahbl_s07_hsize_slv_i    ;
  wire                    ahbl_s07_hmastlock_slv_i;
  wire [3:0]              ahbl_s07_hprot_slv_i    ;
  wire [1:0]              ahbl_s07_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s07_hwdata_slv_i   ;
  wire                    ahbl_s07_hwrite_slv_i   ;
  wire                    ahbl_s07_hreadyout_slv_o;
  wire                    ahbl_s07_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s07_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_07 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s07_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s07_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s07_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s07_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s07_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s07_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s07_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s07_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s07_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s07_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s07_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s07_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s07_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[7]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[7]  ));
end

if (TOTAL_MASTER_CNT > 8) begin : mst_08
  wire                    ahbl_s08_hsel_slv_i     ;
  wire                    ahbl_s08_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s08_haddr_slv_i    ;
  wire [2:0]              ahbl_s08_hburst_slv_i   ;
  wire [2:0]              ahbl_s08_hsize_slv_i    ;
  wire                    ahbl_s08_hmastlock_slv_i;
  wire [3:0]              ahbl_s08_hprot_slv_i    ;
  wire [1:0]              ahbl_s08_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s08_hwdata_slv_i   ;
  wire                    ahbl_s08_hwrite_slv_i   ;
  wire                    ahbl_s08_hreadyout_slv_o;
  wire                    ahbl_s08_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s08_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_08 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s08_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s08_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s08_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s08_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s08_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s08_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s08_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s08_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s08_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s08_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s08_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s08_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s08_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[8]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[8]  ));
end

if (TOTAL_MASTER_CNT > 9) begin : mst_09
  wire                    ahbl_s09_hsel_slv_i     ;
  wire                    ahbl_s09_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s09_haddr_slv_i    ;
  wire [2:0]              ahbl_s09_hburst_slv_i   ;
  wire [2:0]              ahbl_s09_hsize_slv_i    ;
  wire                    ahbl_s09_hmastlock_slv_i;
  wire [3:0]              ahbl_s09_hprot_slv_i    ;
  wire [1:0]              ahbl_s09_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s09_hwdata_slv_i   ;
  wire                    ahbl_s09_hwrite_slv_i   ;
  wire                    ahbl_s09_hreadyout_slv_o;
  wire                    ahbl_s09_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s09_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_09 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s09_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s09_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s09_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s09_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s09_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s09_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s09_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s09_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s09_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s09_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s09_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s09_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s09_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[9]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[9]  ));
end

if (TOTAL_MASTER_CNT > 10) begin : mst_10
  wire                    ahbl_s10_hsel_slv_i     ;
  wire                    ahbl_s10_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s10_haddr_slv_i    ;
  wire [2:0]              ahbl_s10_hburst_slv_i   ;
  wire [2:0]              ahbl_s10_hsize_slv_i    ;
  wire                    ahbl_s10_hmastlock_slv_i;
  wire [3:0]              ahbl_s10_hprot_slv_i    ;
  wire [1:0]              ahbl_s10_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s10_hwdata_slv_i   ;
  wire                    ahbl_s10_hwrite_slv_i   ;
  wire                    ahbl_s10_hreadyout_slv_o;
  wire                    ahbl_s10_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s10_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_10 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s10_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s10_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s10_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s10_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s10_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s10_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s10_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s10_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s10_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s10_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s10_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s10_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s10_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[10]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[10]  ));
end

if (TOTAL_MASTER_CNT > 11) begin : mst_11
  wire                    ahbl_s11_hsel_slv_i     ;
  wire                    ahbl_s11_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s11_haddr_slv_i    ;
  wire [2:0]              ahbl_s11_hburst_slv_i   ;
  wire [2:0]              ahbl_s11_hsize_slv_i    ;
  wire                    ahbl_s11_hmastlock_slv_i;
  wire [3:0]              ahbl_s11_hprot_slv_i    ;
  wire [1:0]              ahbl_s11_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s11_hwdata_slv_i   ;
  wire                    ahbl_s11_hwrite_slv_i   ;
  wire                    ahbl_s11_hreadyout_slv_o;
  wire                    ahbl_s11_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s11_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_11 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s11_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s11_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s11_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s11_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s11_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s11_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s11_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s11_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s11_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s11_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s11_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s11_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s11_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[11]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[11]  ));
end

if (TOTAL_MASTER_CNT > 12) begin : mst_12
  wire                    ahbl_s12_hsel_slv_i     ;
  wire                    ahbl_s12_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s12_haddr_slv_i    ;
  wire [2:0]              ahbl_s12_hburst_slv_i   ;
  wire [2:0]              ahbl_s12_hsize_slv_i    ;
  wire                    ahbl_s12_hmastlock_slv_i;
  wire [3:0]              ahbl_s12_hprot_slv_i    ;
  wire [1:0]              ahbl_s12_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s12_hwdata_slv_i   ;
  wire                    ahbl_s12_hwrite_slv_i   ;
  wire                    ahbl_s12_hreadyout_slv_o;
  wire                    ahbl_s12_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s12_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_12 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s12_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s12_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s12_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s12_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s12_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s12_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s12_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s12_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s12_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s12_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s12_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s12_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s12_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[12]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[12]  ));
end

if (TOTAL_MASTER_CNT > 13) begin : mst_13
  wire                    ahbl_s13_hsel_slv_i     ;
  wire                    ahbl_s13_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s13_haddr_slv_i    ;
  wire [2:0]              ahbl_s13_hburst_slv_i   ;
  wire [2:0]              ahbl_s13_hsize_slv_i    ;
  wire                    ahbl_s13_hmastlock_slv_i;
  wire [3:0]              ahbl_s13_hprot_slv_i    ;
  wire [1:0]              ahbl_s13_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s13_hwdata_slv_i   ;
  wire                    ahbl_s13_hwrite_slv_i   ;
  wire                    ahbl_s13_hreadyout_slv_o;
  wire                    ahbl_s13_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s13_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_13 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s13_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s13_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s13_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s13_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s13_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s13_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s13_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s13_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s13_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s13_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s13_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s13_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s13_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[13]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[13]  ));
end

if (TOTAL_MASTER_CNT > 14) begin : mst_14
  wire                    ahbl_s14_hsel_slv_i     ;
  wire                    ahbl_s14_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s14_haddr_slv_i    ;
  wire [2:0]              ahbl_s14_hburst_slv_i   ;
  wire [2:0]              ahbl_s14_hsize_slv_i    ;
  wire                    ahbl_s14_hmastlock_slv_i;
  wire [3:0]              ahbl_s14_hprot_slv_i    ;
  wire [1:0]              ahbl_s14_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s14_hwdata_slv_i   ;
  wire                    ahbl_s14_hwrite_slv_i   ;
  wire                    ahbl_s14_hreadyout_slv_o;
  wire                    ahbl_s14_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s14_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_14 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s14_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s14_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s14_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s14_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s14_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s14_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s14_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s14_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s14_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s14_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s14_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s14_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s14_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[14]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[14]  ));
end

if (TOTAL_MASTER_CNT > 15) begin : mst_15
  wire                    ahbl_s15_hsel_slv_i     ;
  wire                    ahbl_s15_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s15_haddr_slv_i    ;
  wire [2:0]              ahbl_s15_hburst_slv_i   ;
  wire [2:0]              ahbl_s15_hsize_slv_i    ;
  wire                    ahbl_s15_hmastlock_slv_i;
  wire [3:0]              ahbl_s15_hprot_slv_i    ;
  wire [1:0]              ahbl_s15_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s15_hwdata_slv_i   ;
  wire                    ahbl_s15_hwrite_slv_i   ;
  wire                    ahbl_s15_hreadyout_slv_o;
  wire                    ahbl_s15_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s15_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_15 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s15_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s15_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s15_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s15_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s15_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s15_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s15_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s15_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s15_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s15_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s15_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s15_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s15_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[15]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[15]  ));
end

if (TOTAL_MASTER_CNT > 16) begin : mst_16
  wire                    ahbl_s16_hsel_slv_i     ;
  wire                    ahbl_s16_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s16_haddr_slv_i    ;
  wire [2:0]              ahbl_s16_hburst_slv_i   ;
  wire [2:0]              ahbl_s16_hsize_slv_i    ;
  wire                    ahbl_s16_hmastlock_slv_i;
  wire [3:0]              ahbl_s16_hprot_slv_i    ;
  wire [1:0]              ahbl_s16_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s16_hwdata_slv_i   ;
  wire                    ahbl_s16_hwrite_slv_i   ;
  wire                    ahbl_s16_hreadyout_slv_o;
  wire                    ahbl_s16_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s16_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_16 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s16_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s16_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s16_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s16_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s16_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s16_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s16_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s16_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s16_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s16_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s16_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s16_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s16_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[16]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[16]  ));
end

if (TOTAL_MASTER_CNT > 17) begin : mst_17
  wire                    ahbl_s17_hsel_slv_i     ;
  wire                    ahbl_s17_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s17_haddr_slv_i    ;
  wire [2:0]              ahbl_s17_hburst_slv_i   ;
  wire [2:0]              ahbl_s17_hsize_slv_i    ;
  wire                    ahbl_s17_hmastlock_slv_i;
  wire [3:0]              ahbl_s17_hprot_slv_i    ;
  wire [1:0]              ahbl_s17_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s17_hwdata_slv_i   ;
  wire                    ahbl_s17_hwrite_slv_i   ;
  wire                    ahbl_s17_hreadyout_slv_o;
  wire                    ahbl_s17_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s17_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_17 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s17_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s17_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s17_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s17_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s17_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s17_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s17_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s17_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s17_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s17_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s17_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s17_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s17_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[17]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[17]  ));
end

if (TOTAL_MASTER_CNT > 18) begin : mst_18
  wire                    ahbl_s18_hsel_slv_i     ;
  wire                    ahbl_s18_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s18_haddr_slv_i    ;
  wire [2:0]              ahbl_s18_hburst_slv_i   ;
  wire [2:0]              ahbl_s18_hsize_slv_i    ;
  wire                    ahbl_s18_hmastlock_slv_i;
  wire [3:0]              ahbl_s18_hprot_slv_i    ;
  wire [1:0]              ahbl_s18_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s18_hwdata_slv_i   ;
  wire                    ahbl_s18_hwrite_slv_i   ;
  wire                    ahbl_s18_hreadyout_slv_o;
  wire                    ahbl_s18_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s18_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_18 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s18_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s18_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s18_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s18_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s18_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s18_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s18_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s18_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s18_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s18_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s18_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s18_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s18_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[18]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[18]  ));
end

if (TOTAL_MASTER_CNT > 19) begin : mst_19
  wire                    ahbl_s19_hsel_slv_i     ;
  wire                    ahbl_s19_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s19_haddr_slv_i    ;
  wire [2:0]              ahbl_s19_hburst_slv_i   ;
  wire [2:0]              ahbl_s19_hsize_slv_i    ;
  wire                    ahbl_s19_hmastlock_slv_i;
  wire [3:0]              ahbl_s19_hprot_slv_i    ;
  wire [1:0]              ahbl_s19_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s19_hwdata_slv_i   ;
  wire                    ahbl_s19_hwrite_slv_i   ;
  wire                    ahbl_s19_hreadyout_slv_o;
  wire                    ahbl_s19_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s19_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_19 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s19_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s19_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s19_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s19_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s19_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s19_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s19_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s19_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s19_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s19_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s19_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s19_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s19_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[19]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[19]  ));
end

if (TOTAL_MASTER_CNT > 20) begin : mst_20
  wire                    ahbl_s20_hsel_slv_i     ;
  wire                    ahbl_s20_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s20_haddr_slv_i    ;
  wire [2:0]              ahbl_s20_hburst_slv_i   ;
  wire [2:0]              ahbl_s20_hsize_slv_i    ;
  wire                    ahbl_s20_hmastlock_slv_i;
  wire [3:0]              ahbl_s20_hprot_slv_i    ;
  wire [1:0]              ahbl_s20_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s20_hwdata_slv_i   ;
  wire                    ahbl_s20_hwrite_slv_i   ;
  wire                    ahbl_s20_hreadyout_slv_o;
  wire                    ahbl_s20_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s20_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_20 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s20_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s20_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s20_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s20_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s20_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s20_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s20_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s20_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s20_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s20_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s20_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s20_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s20_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[20]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[20]  ));
end

if (TOTAL_MASTER_CNT > 21) begin : mst_21
  wire                    ahbl_s21_hsel_slv_i     ;
  wire                    ahbl_s21_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s21_haddr_slv_i    ;
  wire [2:0]              ahbl_s21_hburst_slv_i   ;
  wire [2:0]              ahbl_s21_hsize_slv_i    ;
  wire                    ahbl_s21_hmastlock_slv_i;
  wire [3:0]              ahbl_s21_hprot_slv_i    ;
  wire [1:0]              ahbl_s21_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s21_hwdata_slv_i   ;
  wire                    ahbl_s21_hwrite_slv_i   ;
  wire                    ahbl_s21_hreadyout_slv_o;
  wire                    ahbl_s21_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s21_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_21 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s21_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s21_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s21_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s21_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s21_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s21_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s21_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s21_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s21_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s21_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s21_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s21_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s21_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[21]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[21]  ));
end

if (TOTAL_MASTER_CNT > 22) begin : mst_22
  wire                    ahbl_s22_hsel_slv_i     ;
  wire                    ahbl_s22_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s22_haddr_slv_i    ;
  wire [2:0]              ahbl_s22_hburst_slv_i   ;
  wire [2:0]              ahbl_s22_hsize_slv_i    ;
  wire                    ahbl_s22_hmastlock_slv_i;
  wire [3:0]              ahbl_s22_hprot_slv_i    ;
  wire [1:0]              ahbl_s22_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s22_hwdata_slv_i   ;
  wire                    ahbl_s22_hwrite_slv_i   ;
  wire                    ahbl_s22_hreadyout_slv_o;
  wire                    ahbl_s22_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s22_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_22 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s22_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s22_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s22_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s22_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s22_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s22_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s22_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s22_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s22_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s22_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s22_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s22_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s22_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[22]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[22]  ));
end

if (TOTAL_MASTER_CNT > 23) begin : mst_23
  wire                    ahbl_s23_hsel_slv_i     ;
  wire                    ahbl_s23_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s23_haddr_slv_i    ;
  wire [2:0]              ahbl_s23_hburst_slv_i   ;
  wire [2:0]              ahbl_s23_hsize_slv_i    ;
  wire                    ahbl_s23_hmastlock_slv_i;
  wire [3:0]              ahbl_s23_hprot_slv_i    ;
  wire [1:0]              ahbl_s23_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s23_hwdata_slv_i   ;
  wire                    ahbl_s23_hwrite_slv_i   ;
  wire                    ahbl_s23_hreadyout_slv_o;
  wire                    ahbl_s23_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s23_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_23 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s23_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s23_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s23_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s23_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s23_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s23_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s23_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s23_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s23_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s23_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s23_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s23_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s23_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[23]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[23]  ));
end

if (TOTAL_MASTER_CNT > 24) begin : mst_24
  wire                    ahbl_s24_hsel_slv_i     ;
  wire                    ahbl_s24_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s24_haddr_slv_i    ;
  wire [2:0]              ahbl_s24_hburst_slv_i   ;
  wire [2:0]              ahbl_s24_hsize_slv_i    ;
  wire                    ahbl_s24_hmastlock_slv_i;
  wire [3:0]              ahbl_s24_hprot_slv_i    ;
  wire [1:0]              ahbl_s24_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s24_hwdata_slv_i   ;
  wire                    ahbl_s24_hwrite_slv_i   ;
  wire                    ahbl_s24_hreadyout_slv_o;
  wire                    ahbl_s24_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s24_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_24 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s24_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s24_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s24_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s24_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s24_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s24_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s24_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s24_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s24_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s24_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s24_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s24_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s24_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[24]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[24]  ));
end

if (TOTAL_MASTER_CNT > 25) begin : mst_25
  wire                    ahbl_s25_hsel_slv_i     ;
  wire                    ahbl_s25_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s25_haddr_slv_i    ;
  wire [2:0]              ahbl_s25_hburst_slv_i   ;
  wire [2:0]              ahbl_s25_hsize_slv_i    ;
  wire                    ahbl_s25_hmastlock_slv_i;
  wire [3:0]              ahbl_s25_hprot_slv_i    ;
  wire [1:0]              ahbl_s25_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s25_hwdata_slv_i   ;
  wire                    ahbl_s25_hwrite_slv_i   ;
  wire                    ahbl_s25_hreadyout_slv_o;
  wire                    ahbl_s25_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s25_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_25 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s25_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s25_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s25_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s25_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s25_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s25_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s25_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s25_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s25_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s25_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s25_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s25_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s25_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[25]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[25]  ));
end

if (TOTAL_MASTER_CNT > 26) begin : mst_26
  wire                    ahbl_s26_hsel_slv_i     ;
  wire                    ahbl_s26_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s26_haddr_slv_i    ;
  wire [2:0]              ahbl_s26_hburst_slv_i   ;
  wire [2:0]              ahbl_s26_hsize_slv_i    ;
  wire                    ahbl_s26_hmastlock_slv_i;
  wire [3:0]              ahbl_s26_hprot_slv_i    ;
  wire [1:0]              ahbl_s26_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s26_hwdata_slv_i   ;
  wire                    ahbl_s26_hwrite_slv_i   ;
  wire                    ahbl_s26_hreadyout_slv_o;
  wire                    ahbl_s26_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s26_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_26 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s26_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s26_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s26_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s26_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s26_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s26_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s26_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s26_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s26_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s26_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s26_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s26_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s26_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[26]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[26]  ));
end

if (TOTAL_MASTER_CNT > 27) begin : mst_27
  wire                    ahbl_s27_hsel_slv_i     ;
  wire                    ahbl_s27_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s27_haddr_slv_i    ;
  wire [2:0]              ahbl_s27_hburst_slv_i   ;
  wire [2:0]              ahbl_s27_hsize_slv_i    ;
  wire                    ahbl_s27_hmastlock_slv_i;
  wire [3:0]              ahbl_s27_hprot_slv_i    ;
  wire [1:0]              ahbl_s27_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s27_hwdata_slv_i   ;
  wire                    ahbl_s27_hwrite_slv_i   ;
  wire                    ahbl_s27_hreadyout_slv_o;
  wire                    ahbl_s27_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s27_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_27 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s27_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s27_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s27_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s27_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s27_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s27_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s27_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s27_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s27_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s27_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s27_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s27_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s27_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[27]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[27]  ));
end

if (TOTAL_MASTER_CNT > 28) begin : mst_28
  wire                    ahbl_s28_hsel_slv_i     ;
  wire                    ahbl_s28_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s28_haddr_slv_i    ;
  wire [2:0]              ahbl_s28_hburst_slv_i   ;
  wire [2:0]              ahbl_s28_hsize_slv_i    ;
  wire                    ahbl_s28_hmastlock_slv_i;
  wire [3:0]              ahbl_s28_hprot_slv_i    ;
  wire [1:0]              ahbl_s28_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s28_hwdata_slv_i   ;
  wire                    ahbl_s28_hwrite_slv_i   ;
  wire                    ahbl_s28_hreadyout_slv_o;
  wire                    ahbl_s28_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s28_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_28 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s28_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s28_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s28_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s28_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s28_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s28_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s28_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s28_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s28_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s28_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s28_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s28_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s28_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[28]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[28]  ));
end

if (TOTAL_MASTER_CNT > 29) begin : mst_29
  wire                    ahbl_s29_hsel_slv_i     ;
  wire                    ahbl_s29_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s29_haddr_slv_i    ;
  wire [2:0]              ahbl_s29_hburst_slv_i   ;
  wire [2:0]              ahbl_s29_hsize_slv_i    ;
  wire                    ahbl_s29_hmastlock_slv_i;
  wire [3:0]              ahbl_s29_hprot_slv_i    ;
  wire [1:0]              ahbl_s29_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s29_hwdata_slv_i   ;
  wire                    ahbl_s29_hwrite_slv_i   ;
  wire                    ahbl_s29_hreadyout_slv_o;
  wire                    ahbl_s29_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s29_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_29 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s29_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s29_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s29_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s29_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s29_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s29_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s29_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s29_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s29_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s29_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s29_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s29_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s29_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[29]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[29]  ));
end

if (TOTAL_MASTER_CNT > 30) begin : mst_30
  wire                    ahbl_s30_hsel_slv_i     ;
  wire                    ahbl_s30_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s30_haddr_slv_i    ;
  wire [2:0]              ahbl_s30_hburst_slv_i   ;
  wire [2:0]              ahbl_s30_hsize_slv_i    ;
  wire                    ahbl_s30_hmastlock_slv_i;
  wire [3:0]              ahbl_s30_hprot_slv_i    ;
  wire [1:0]              ahbl_s30_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s30_hwdata_slv_i   ;
  wire                    ahbl_s30_hwrite_slv_i   ;
  wire                    ahbl_s30_hreadyout_slv_o;
  wire                    ahbl_s30_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s30_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_30 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s30_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s30_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s30_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s30_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s30_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s30_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s30_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s30_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s30_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s30_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s30_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s30_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s30_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[30]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[30]  ));
end

if (TOTAL_MASTER_CNT > 31) begin : mst_31
  wire                    ahbl_s31_hsel_slv_i     ;
  wire                    ahbl_s31_hready_slv_i   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_s31_haddr_slv_i    ;
  wire [2:0]              ahbl_s31_hburst_slv_i   ;
  wire [2:0]              ahbl_s31_hsize_slv_i    ;
  wire                    ahbl_s31_hmastlock_slv_i;
  wire [3:0]              ahbl_s31_hprot_slv_i    ;
  wire [1:0]              ahbl_s31_htrans_slv_i   ;
  wire [DATA_WIDTH-1:0]   ahbl_s31_hwdata_slv_i   ;
  wire                    ahbl_s31_hwrite_slv_i   ;
  wire                    ahbl_s31_hreadyout_slv_o;
  wire                    ahbl_s31_hresp_slv_o    ;
  wire [DATA_WIDTH-1:0]   ahbl_s31_hrdata_slv_o   ;

  lscc_ahbl_master_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_mst_31 (
    .ahbl_hclk_i        (ahbl_hclk_i             ),
    .ahbl_hresetn_i     (ahbl_hresetn_i          ),
    .ahbl_hsel_o        (ahbl_s31_hsel_slv_i     ),
    .ahbl_hready_o      (ahbl_s31_hready_slv_i   ),
    .ahbl_haddr_o       (ahbl_s31_haddr_slv_i    ),
    .ahbl_hburst_o      (ahbl_s31_hburst_slv_i   ),
    .ahbl_hsize_o       (ahbl_s31_hsize_slv_i    ),
    .ahbl_hmastlock_o   (ahbl_s31_hmastlock_slv_i),
    .ahbl_hprot_o       (ahbl_s31_hprot_slv_i    ),
    .ahbl_htrans_o      (ahbl_s31_htrans_slv_i   ),
    .ahbl_hwdata_o      (ahbl_s31_hwdata_slv_i   ),
    .ahbl_hwrite_o      (ahbl_s31_hwrite_slv_i   ),
    .ahbl_hreadyout_i   (ahbl_s31_hreadyout_slv_o),
    .ahbl_hresp_i       (ahbl_s31_hresp_slv_o    ),
    .ahbl_hrdata_i      (ahbl_s31_hrdata_slv_o   ),
    .ahbl_mstr_dummy_in (ahbl_mstr_dummy_in[31]   ),
    .ahbl_mstr_dummy_out(ahbl_mstr_dummy_out[31]  ));
end


// Instantiating Dummy Slaves
if (TOTAL_SLAVE_CNT > 0) begin : slv_00
  wire                    ahbl_m00_hsel_mstr_o     ;
  wire                    ahbl_m00_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m00_haddr_mstr_o    ;
  wire [2:0]              ahbl_m00_hburst_mstr_o   ;
  wire [2:0]              ahbl_m00_hsize_mstr_o    ;
  wire                    ahbl_m00_hmastlock_mstr_o;
  wire [3:0]              ahbl_m00_hprot_mstr_o    ;
  wire [1:0]              ahbl_m00_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m00_hwdata_mstr_o   ;
  wire                    ahbl_m00_hwrite_mstr_o   ;
  wire                    ahbl_m00_hready_mstr_i   ;
  wire                    ahbl_m00_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m00_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_00 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m00_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m00_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m00_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m00_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m00_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m00_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m00_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m00_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m00_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m00_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m00_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m00_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m00_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[0]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[0]    ));
end

if (TOTAL_SLAVE_CNT > 1) begin : slv_01
  wire                    ahbl_m01_hsel_mstr_o     ;
  wire                    ahbl_m01_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m01_haddr_mstr_o    ;
  wire [2:0]              ahbl_m01_hburst_mstr_o   ;
  wire [2:0]              ahbl_m01_hsize_mstr_o    ;
  wire                    ahbl_m01_hmastlock_mstr_o;
  wire [3:0]              ahbl_m01_hprot_mstr_o    ;
  wire [1:0]              ahbl_m01_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m01_hwdata_mstr_o   ;
  wire                    ahbl_m01_hwrite_mstr_o   ;
  wire                    ahbl_m01_hready_mstr_i   ;
  wire                    ahbl_m01_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m01_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_01 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m01_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m01_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m01_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m01_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m01_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m01_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m01_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m01_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m01_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m01_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m01_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m01_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m01_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[1]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[1]    ));
end

if (TOTAL_SLAVE_CNT > 2) begin : slv_02
  wire                    ahbl_m02_hsel_mstr_o     ;
  wire                    ahbl_m02_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m02_haddr_mstr_o    ;
  wire [2:0]              ahbl_m02_hburst_mstr_o   ;
  wire [2:0]              ahbl_m02_hsize_mstr_o    ;
  wire                    ahbl_m02_hmastlock_mstr_o;
  wire [3:0]              ahbl_m02_hprot_mstr_o    ;
  wire [1:0]              ahbl_m02_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m02_hwdata_mstr_o   ;
  wire                    ahbl_m02_hwrite_mstr_o   ;
  wire                    ahbl_m02_hready_mstr_i   ;
  wire                    ahbl_m02_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m02_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_02 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m02_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m02_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m02_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m02_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m02_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m02_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m02_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m02_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m02_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m02_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m02_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m02_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m02_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[2]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[2]    ));
end

if (TOTAL_SLAVE_CNT > 3) begin : slv_03
  wire                    ahbl_m03_hsel_mstr_o     ;
  wire                    ahbl_m03_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m03_haddr_mstr_o    ;
  wire [2:0]              ahbl_m03_hburst_mstr_o   ;
  wire [2:0]              ahbl_m03_hsize_mstr_o    ;
  wire                    ahbl_m03_hmastlock_mstr_o;
  wire [3:0]              ahbl_m03_hprot_mstr_o    ;
  wire [1:0]              ahbl_m03_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m03_hwdata_mstr_o   ;
  wire                    ahbl_m03_hwrite_mstr_o   ;
  wire                    ahbl_m03_hready_mstr_i   ;
  wire                    ahbl_m03_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m03_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_03 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m03_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m03_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m03_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m03_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m03_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m03_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m03_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m03_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m03_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m03_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m03_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m03_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m03_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[3]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[3]    ));
end

if (TOTAL_SLAVE_CNT > 4) begin : slv_04
  wire                    ahbl_m04_hsel_mstr_o     ;
  wire                    ahbl_m04_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m04_haddr_mstr_o    ;
  wire [2:0]              ahbl_m04_hburst_mstr_o   ;
  wire [2:0]              ahbl_m04_hsize_mstr_o    ;
  wire                    ahbl_m04_hmastlock_mstr_o;
  wire [3:0]              ahbl_m04_hprot_mstr_o    ;
  wire [1:0]              ahbl_m04_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m04_hwdata_mstr_o   ;
  wire                    ahbl_m04_hwrite_mstr_o   ;
  wire                    ahbl_m04_hready_mstr_i   ;
  wire                    ahbl_m04_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m04_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_04 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m04_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m04_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m04_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m04_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m04_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m04_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m04_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m04_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m04_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m04_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m04_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m04_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m04_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[4]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[4]    ));
end

if (TOTAL_SLAVE_CNT > 5) begin : slv_05
  wire                    ahbl_m05_hsel_mstr_o     ;
  wire                    ahbl_m05_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m05_haddr_mstr_o    ;
  wire [2:0]              ahbl_m05_hburst_mstr_o   ;
  wire [2:0]              ahbl_m05_hsize_mstr_o    ;
  wire                    ahbl_m05_hmastlock_mstr_o;
  wire [3:0]              ahbl_m05_hprot_mstr_o    ;
  wire [1:0]              ahbl_m05_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m05_hwdata_mstr_o   ;
  wire                    ahbl_m05_hwrite_mstr_o   ;
  wire                    ahbl_m05_hready_mstr_i   ;
  wire                    ahbl_m05_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m05_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_05 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m05_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m05_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m05_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m05_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m05_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m05_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m05_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m05_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m05_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m05_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m05_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m05_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m05_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[5]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[5]    ));
end

if (TOTAL_SLAVE_CNT > 6) begin : slv_06
  wire                    ahbl_m06_hsel_mstr_o     ;
  wire                    ahbl_m06_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m06_haddr_mstr_o    ;
  wire [2:0]              ahbl_m06_hburst_mstr_o   ;
  wire [2:0]              ahbl_m06_hsize_mstr_o    ;
  wire                    ahbl_m06_hmastlock_mstr_o;
  wire [3:0]              ahbl_m06_hprot_mstr_o    ;
  wire [1:0]              ahbl_m06_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m06_hwdata_mstr_o   ;
  wire                    ahbl_m06_hwrite_mstr_o   ;
  wire                    ahbl_m06_hready_mstr_i   ;
  wire                    ahbl_m06_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m06_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_06 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m06_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m06_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m06_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m06_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m06_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m06_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m06_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m06_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m06_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m06_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m06_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m06_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m06_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[6]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[6]    ));
end

if (TOTAL_SLAVE_CNT > 7) begin : slv_07
  wire                    ahbl_m07_hsel_mstr_o     ;
  wire                    ahbl_m07_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m07_haddr_mstr_o    ;
  wire [2:0]              ahbl_m07_hburst_mstr_o   ;
  wire [2:0]              ahbl_m07_hsize_mstr_o    ;
  wire                    ahbl_m07_hmastlock_mstr_o;
  wire [3:0]              ahbl_m07_hprot_mstr_o    ;
  wire [1:0]              ahbl_m07_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m07_hwdata_mstr_o   ;
  wire                    ahbl_m07_hwrite_mstr_o   ;
  wire                    ahbl_m07_hready_mstr_i   ;
  wire                    ahbl_m07_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m07_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_07 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m07_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m07_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m07_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m07_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m07_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m07_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m07_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m07_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m07_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m07_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m07_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m07_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m07_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[7]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[7]    ));
end

if (TOTAL_SLAVE_CNT > 8) begin : slv_08
  wire                    ahbl_m08_hsel_mstr_o     ;
  wire                    ahbl_m08_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m08_haddr_mstr_o    ;
  wire [2:0]              ahbl_m08_hburst_mstr_o   ;
  wire [2:0]              ahbl_m08_hsize_mstr_o    ;
  wire                    ahbl_m08_hmastlock_mstr_o;
  wire [3:0]              ahbl_m08_hprot_mstr_o    ;
  wire [1:0]              ahbl_m08_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m08_hwdata_mstr_o   ;
  wire                    ahbl_m08_hwrite_mstr_o   ;
  wire                    ahbl_m08_hready_mstr_i   ;
  wire                    ahbl_m08_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m08_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_08 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m08_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m08_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m08_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m08_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m08_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m08_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m08_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m08_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m08_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m08_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m08_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m08_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m08_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[8]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[8]    ));
end

if (TOTAL_SLAVE_CNT > 9) begin : slv_09
  wire                    ahbl_m09_hsel_mstr_o     ;
  wire                    ahbl_m09_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m09_haddr_mstr_o    ;
  wire [2:0]              ahbl_m09_hburst_mstr_o   ;
  wire [2:0]              ahbl_m09_hsize_mstr_o    ;
  wire                    ahbl_m09_hmastlock_mstr_o;
  wire [3:0]              ahbl_m09_hprot_mstr_o    ;
  wire [1:0]              ahbl_m09_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m09_hwdata_mstr_o   ;
  wire                    ahbl_m09_hwrite_mstr_o   ;
  wire                    ahbl_m09_hready_mstr_i   ;
  wire                    ahbl_m09_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m09_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_09 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m09_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m09_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m09_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m09_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m09_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m09_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m09_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m09_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m09_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m09_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m09_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m09_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m09_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[9]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[9]    ));
end

if (TOTAL_SLAVE_CNT > 10) begin : slv_10
  wire                    ahbl_m10_hsel_mstr_o     ;
  wire                    ahbl_m10_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m10_haddr_mstr_o    ;
  wire [2:0]              ahbl_m10_hburst_mstr_o   ;
  wire [2:0]              ahbl_m10_hsize_mstr_o    ;
  wire                    ahbl_m10_hmastlock_mstr_o;
  wire [3:0]              ahbl_m10_hprot_mstr_o    ;
  wire [1:0]              ahbl_m10_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m10_hwdata_mstr_o   ;
  wire                    ahbl_m10_hwrite_mstr_o   ;
  wire                    ahbl_m10_hready_mstr_i   ;
  wire                    ahbl_m10_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m10_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_10 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m10_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m10_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m10_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m10_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m10_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m10_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m10_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m10_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m10_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m10_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m10_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m10_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m10_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[10]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[10]    ));
end

if (TOTAL_SLAVE_CNT > 11) begin : slv_11
  wire                    ahbl_m11_hsel_mstr_o     ;
  wire                    ahbl_m11_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m11_haddr_mstr_o    ;
  wire [2:0]              ahbl_m11_hburst_mstr_o   ;
  wire [2:0]              ahbl_m11_hsize_mstr_o    ;
  wire                    ahbl_m11_hmastlock_mstr_o;
  wire [3:0]              ahbl_m11_hprot_mstr_o    ;
  wire [1:0]              ahbl_m11_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m11_hwdata_mstr_o   ;
  wire                    ahbl_m11_hwrite_mstr_o   ;
  wire                    ahbl_m11_hready_mstr_i   ;
  wire                    ahbl_m11_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m11_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_11 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m11_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m11_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m11_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m11_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m11_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m11_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m11_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m11_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m11_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m11_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m11_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m11_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m11_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[11]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[11]    ));
end

if (TOTAL_SLAVE_CNT > 12) begin : slv_12
  wire                    ahbl_m12_hsel_mstr_o     ;
  wire                    ahbl_m12_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m12_haddr_mstr_o    ;
  wire [2:0]              ahbl_m12_hburst_mstr_o   ;
  wire [2:0]              ahbl_m12_hsize_mstr_o    ;
  wire                    ahbl_m12_hmastlock_mstr_o;
  wire [3:0]              ahbl_m12_hprot_mstr_o    ;
  wire [1:0]              ahbl_m12_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m12_hwdata_mstr_o   ;
  wire                    ahbl_m12_hwrite_mstr_o   ;
  wire                    ahbl_m12_hready_mstr_i   ;
  wire                    ahbl_m12_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m12_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_12 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m12_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m12_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m12_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m12_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m12_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m12_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m12_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m12_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m12_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m12_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m12_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m12_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m12_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[12]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[12]    ));
end

if (TOTAL_SLAVE_CNT > 13) begin : slv_13
  wire                    ahbl_m13_hsel_mstr_o     ;
  wire                    ahbl_m13_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m13_haddr_mstr_o    ;
  wire [2:0]              ahbl_m13_hburst_mstr_o   ;
  wire [2:0]              ahbl_m13_hsize_mstr_o    ;
  wire                    ahbl_m13_hmastlock_mstr_o;
  wire [3:0]              ahbl_m13_hprot_mstr_o    ;
  wire [1:0]              ahbl_m13_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m13_hwdata_mstr_o   ;
  wire                    ahbl_m13_hwrite_mstr_o   ;
  wire                    ahbl_m13_hready_mstr_i   ;
  wire                    ahbl_m13_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m13_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_13 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m13_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m13_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m13_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m13_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m13_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m13_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m13_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m13_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m13_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m13_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m13_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m13_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m13_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[13]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[13]    ));
end

if (TOTAL_SLAVE_CNT > 14) begin : slv_14
  wire                    ahbl_m14_hsel_mstr_o     ;
  wire                    ahbl_m14_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m14_haddr_mstr_o    ;
  wire [2:0]              ahbl_m14_hburst_mstr_o   ;
  wire [2:0]              ahbl_m14_hsize_mstr_o    ;
  wire                    ahbl_m14_hmastlock_mstr_o;
  wire [3:0]              ahbl_m14_hprot_mstr_o    ;
  wire [1:0]              ahbl_m14_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m14_hwdata_mstr_o   ;
  wire                    ahbl_m14_hwrite_mstr_o   ;
  wire                    ahbl_m14_hready_mstr_i   ;
  wire                    ahbl_m14_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m14_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_14 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m14_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m14_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m14_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m14_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m14_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m14_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m14_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m14_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m14_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m14_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m14_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m14_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m14_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[14]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[14]    ));
end

if (TOTAL_SLAVE_CNT > 15) begin : slv_15
  wire                    ahbl_m15_hsel_mstr_o     ;
  wire                    ahbl_m15_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m15_haddr_mstr_o    ;
  wire [2:0]              ahbl_m15_hburst_mstr_o   ;
  wire [2:0]              ahbl_m15_hsize_mstr_o    ;
  wire                    ahbl_m15_hmastlock_mstr_o;
  wire [3:0]              ahbl_m15_hprot_mstr_o    ;
  wire [1:0]              ahbl_m15_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m15_hwdata_mstr_o   ;
  wire                    ahbl_m15_hwrite_mstr_o   ;
  wire                    ahbl_m15_hready_mstr_i   ;
  wire                    ahbl_m15_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m15_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_15 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m15_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m15_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m15_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m15_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m15_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m15_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m15_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m15_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m15_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m15_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m15_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m15_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m15_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[15]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[15]    ));
end

if (TOTAL_SLAVE_CNT > 16) begin : slv_16
  wire                    ahbl_m16_hsel_mstr_o     ;
  wire                    ahbl_m16_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m16_haddr_mstr_o    ;
  wire [2:0]              ahbl_m16_hburst_mstr_o   ;
  wire [2:0]              ahbl_m16_hsize_mstr_o    ;
  wire                    ahbl_m16_hmastlock_mstr_o;
  wire [3:0]              ahbl_m16_hprot_mstr_o    ;
  wire [1:0]              ahbl_m16_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m16_hwdata_mstr_o   ;
  wire                    ahbl_m16_hwrite_mstr_o   ;
  wire                    ahbl_m16_hready_mstr_i   ;
  wire                    ahbl_m16_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m16_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_16 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m16_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m16_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m16_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m16_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m16_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m16_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m16_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m16_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m16_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m16_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m16_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m16_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m16_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[16]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[16]    ));
end

if (TOTAL_SLAVE_CNT > 17) begin : slv_17
  wire                    ahbl_m17_hsel_mstr_o     ;
  wire                    ahbl_m17_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m17_haddr_mstr_o    ;
  wire [2:0]              ahbl_m17_hburst_mstr_o   ;
  wire [2:0]              ahbl_m17_hsize_mstr_o    ;
  wire                    ahbl_m17_hmastlock_mstr_o;
  wire [3:0]              ahbl_m17_hprot_mstr_o    ;
  wire [1:0]              ahbl_m17_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m17_hwdata_mstr_o   ;
  wire                    ahbl_m17_hwrite_mstr_o   ;
  wire                    ahbl_m17_hready_mstr_i   ;
  wire                    ahbl_m17_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m17_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_17 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m17_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m17_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m17_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m17_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m17_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m17_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m17_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m17_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m17_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m17_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m17_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m17_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m17_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[17]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[17]    ));
end

if (TOTAL_SLAVE_CNT > 18) begin : slv_18
  wire                    ahbl_m18_hsel_mstr_o     ;
  wire                    ahbl_m18_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m18_haddr_mstr_o    ;
  wire [2:0]              ahbl_m18_hburst_mstr_o   ;
  wire [2:0]              ahbl_m18_hsize_mstr_o    ;
  wire                    ahbl_m18_hmastlock_mstr_o;
  wire [3:0]              ahbl_m18_hprot_mstr_o    ;
  wire [1:0]              ahbl_m18_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m18_hwdata_mstr_o   ;
  wire                    ahbl_m18_hwrite_mstr_o   ;
  wire                    ahbl_m18_hready_mstr_i   ;
  wire                    ahbl_m18_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m18_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_18 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m18_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m18_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m18_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m18_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m18_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m18_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m18_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m18_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m18_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m18_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m18_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m18_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m18_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[18]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[18]    ));
end

if (TOTAL_SLAVE_CNT > 19) begin : slv_19
  wire                    ahbl_m19_hsel_mstr_o     ;
  wire                    ahbl_m19_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m19_haddr_mstr_o    ;
  wire [2:0]              ahbl_m19_hburst_mstr_o   ;
  wire [2:0]              ahbl_m19_hsize_mstr_o    ;
  wire                    ahbl_m19_hmastlock_mstr_o;
  wire [3:0]              ahbl_m19_hprot_mstr_o    ;
  wire [1:0]              ahbl_m19_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m19_hwdata_mstr_o   ;
  wire                    ahbl_m19_hwrite_mstr_o   ;
  wire                    ahbl_m19_hready_mstr_i   ;
  wire                    ahbl_m19_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m19_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_19 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m19_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m19_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m19_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m19_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m19_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m19_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m19_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m19_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m19_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m19_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m19_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m19_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m19_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[19]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[19]    ));
end

if (TOTAL_SLAVE_CNT > 20) begin : slv_20
  wire                    ahbl_m20_hsel_mstr_o     ;
  wire                    ahbl_m20_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m20_haddr_mstr_o    ;
  wire [2:0]              ahbl_m20_hburst_mstr_o   ;
  wire [2:0]              ahbl_m20_hsize_mstr_o    ;
  wire                    ahbl_m20_hmastlock_mstr_o;
  wire [3:0]              ahbl_m20_hprot_mstr_o    ;
  wire [1:0]              ahbl_m20_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m20_hwdata_mstr_o   ;
  wire                    ahbl_m20_hwrite_mstr_o   ;
  wire                    ahbl_m20_hready_mstr_i   ;
  wire                    ahbl_m20_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m20_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_20 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m20_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m20_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m20_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m20_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m20_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m20_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m20_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m20_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m20_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m20_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m20_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m20_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m20_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[20]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[20]    ));
end

if (TOTAL_SLAVE_CNT > 21) begin : slv_21
  wire                    ahbl_m21_hsel_mstr_o     ;
  wire                    ahbl_m21_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m21_haddr_mstr_o    ;
  wire [2:0]              ahbl_m21_hburst_mstr_o   ;
  wire [2:0]              ahbl_m21_hsize_mstr_o    ;
  wire                    ahbl_m21_hmastlock_mstr_o;
  wire [3:0]              ahbl_m21_hprot_mstr_o    ;
  wire [1:0]              ahbl_m21_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m21_hwdata_mstr_o   ;
  wire                    ahbl_m21_hwrite_mstr_o   ;
  wire                    ahbl_m21_hready_mstr_i   ;
  wire                    ahbl_m21_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m21_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_21 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m21_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m21_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m21_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m21_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m21_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m21_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m21_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m21_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m21_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m21_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m21_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m21_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m21_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[21]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[21]    ));
end

if (TOTAL_SLAVE_CNT > 22) begin : slv_22
  wire                    ahbl_m22_hsel_mstr_o     ;
  wire                    ahbl_m22_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m22_haddr_mstr_o    ;
  wire [2:0]              ahbl_m22_hburst_mstr_o   ;
  wire [2:0]              ahbl_m22_hsize_mstr_o    ;
  wire                    ahbl_m22_hmastlock_mstr_o;
  wire [3:0]              ahbl_m22_hprot_mstr_o    ;
  wire [1:0]              ahbl_m22_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m22_hwdata_mstr_o   ;
  wire                    ahbl_m22_hwrite_mstr_o   ;
  wire                    ahbl_m22_hready_mstr_i   ;
  wire                    ahbl_m22_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m22_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_22 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m22_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m22_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m22_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m22_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m22_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m22_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m22_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m22_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m22_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m22_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m22_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m22_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m22_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[22]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[22]    ));
end

if (TOTAL_SLAVE_CNT > 23) begin : slv_23
  wire                    ahbl_m23_hsel_mstr_o     ;
  wire                    ahbl_m23_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m23_haddr_mstr_o    ;
  wire [2:0]              ahbl_m23_hburst_mstr_o   ;
  wire [2:0]              ahbl_m23_hsize_mstr_o    ;
  wire                    ahbl_m23_hmastlock_mstr_o;
  wire [3:0]              ahbl_m23_hprot_mstr_o    ;
  wire [1:0]              ahbl_m23_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m23_hwdata_mstr_o   ;
  wire                    ahbl_m23_hwrite_mstr_o   ;
  wire                    ahbl_m23_hready_mstr_i   ;
  wire                    ahbl_m23_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m23_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_23 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m23_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m23_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m23_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m23_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m23_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m23_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m23_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m23_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m23_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m23_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m23_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m23_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m23_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[23]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[23]    ));
end

if (TOTAL_SLAVE_CNT > 24) begin : slv_24
  wire                    ahbl_m24_hsel_mstr_o     ;
  wire                    ahbl_m24_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m24_haddr_mstr_o    ;
  wire [2:0]              ahbl_m24_hburst_mstr_o   ;
  wire [2:0]              ahbl_m24_hsize_mstr_o    ;
  wire                    ahbl_m24_hmastlock_mstr_o;
  wire [3:0]              ahbl_m24_hprot_mstr_o    ;
  wire [1:0]              ahbl_m24_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m24_hwdata_mstr_o   ;
  wire                    ahbl_m24_hwrite_mstr_o   ;
  wire                    ahbl_m24_hready_mstr_i   ;
  wire                    ahbl_m24_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m24_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_24 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m24_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m24_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m24_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m24_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m24_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m24_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m24_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m24_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m24_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m24_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m24_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m24_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m24_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[24]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[24]    ));
end

if (TOTAL_SLAVE_CNT > 25) begin : slv_25
  wire                    ahbl_m25_hsel_mstr_o     ;
  wire                    ahbl_m25_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m25_haddr_mstr_o    ;
  wire [2:0]              ahbl_m25_hburst_mstr_o   ;
  wire [2:0]              ahbl_m25_hsize_mstr_o    ;
  wire                    ahbl_m25_hmastlock_mstr_o;
  wire [3:0]              ahbl_m25_hprot_mstr_o    ;
  wire [1:0]              ahbl_m25_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m25_hwdata_mstr_o   ;
  wire                    ahbl_m25_hwrite_mstr_o   ;
  wire                    ahbl_m25_hready_mstr_i   ;
  wire                    ahbl_m25_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m25_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_25 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m25_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m25_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m25_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m25_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m25_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m25_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m25_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m25_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m25_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m25_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m25_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m25_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m25_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[25]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[25]    ));
end

if (TOTAL_SLAVE_CNT > 26) begin : slv_26
  wire                    ahbl_m26_hsel_mstr_o     ;
  wire                    ahbl_m26_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m26_haddr_mstr_o    ;
  wire [2:0]              ahbl_m26_hburst_mstr_o   ;
  wire [2:0]              ahbl_m26_hsize_mstr_o    ;
  wire                    ahbl_m26_hmastlock_mstr_o;
  wire [3:0]              ahbl_m26_hprot_mstr_o    ;
  wire [1:0]              ahbl_m26_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m26_hwdata_mstr_o   ;
  wire                    ahbl_m26_hwrite_mstr_o   ;
  wire                    ahbl_m26_hready_mstr_i   ;
  wire                    ahbl_m26_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m26_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_26 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m26_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m26_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m26_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m26_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m26_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m26_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m26_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m26_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m26_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m26_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m26_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m26_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m26_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[26]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[26]    ));
end

if (TOTAL_SLAVE_CNT > 27) begin : slv_27
  wire                    ahbl_m27_hsel_mstr_o     ;
  wire                    ahbl_m27_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m27_haddr_mstr_o    ;
  wire [2:0]              ahbl_m27_hburst_mstr_o   ;
  wire [2:0]              ahbl_m27_hsize_mstr_o    ;
  wire                    ahbl_m27_hmastlock_mstr_o;
  wire [3:0]              ahbl_m27_hprot_mstr_o    ;
  wire [1:0]              ahbl_m27_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m27_hwdata_mstr_o   ;
  wire                    ahbl_m27_hwrite_mstr_o   ;
  wire                    ahbl_m27_hready_mstr_i   ;
  wire                    ahbl_m27_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m27_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_27 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m27_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m27_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m27_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m27_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m27_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m27_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m27_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m27_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m27_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m27_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m27_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m27_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m27_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[27]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[27]    ));
end

if (TOTAL_SLAVE_CNT > 28) begin : slv_28
  wire                    ahbl_m28_hsel_mstr_o     ;
  wire                    ahbl_m28_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m28_haddr_mstr_o    ;
  wire [2:0]              ahbl_m28_hburst_mstr_o   ;
  wire [2:0]              ahbl_m28_hsize_mstr_o    ;
  wire                    ahbl_m28_hmastlock_mstr_o;
  wire [3:0]              ahbl_m28_hprot_mstr_o    ;
  wire [1:0]              ahbl_m28_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m28_hwdata_mstr_o   ;
  wire                    ahbl_m28_hwrite_mstr_o   ;
  wire                    ahbl_m28_hready_mstr_i   ;
  wire                    ahbl_m28_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m28_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_28 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m28_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m28_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m28_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m28_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m28_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m28_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m28_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m28_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m28_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m28_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m28_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m28_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m28_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[28]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[28]    ));
end

if (TOTAL_SLAVE_CNT > 29) begin : slv_29
  wire                    ahbl_m29_hsel_mstr_o     ;
  wire                    ahbl_m29_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m29_haddr_mstr_o    ;
  wire [2:0]              ahbl_m29_hburst_mstr_o   ;
  wire [2:0]              ahbl_m29_hsize_mstr_o    ;
  wire                    ahbl_m29_hmastlock_mstr_o;
  wire [3:0]              ahbl_m29_hprot_mstr_o    ;
  wire [1:0]              ahbl_m29_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m29_hwdata_mstr_o   ;
  wire                    ahbl_m29_hwrite_mstr_o   ;
  wire                    ahbl_m29_hready_mstr_i   ;
  wire                    ahbl_m29_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m29_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_29 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m29_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m29_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m29_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m29_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m29_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m29_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m29_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m29_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m29_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m29_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m29_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m29_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m29_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[29]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[29]    ));
end

if (TOTAL_SLAVE_CNT > 30) begin : slv_30
  wire                    ahbl_m30_hsel_mstr_o     ;
  wire                    ahbl_m30_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m30_haddr_mstr_o    ;
  wire [2:0]              ahbl_m30_hburst_mstr_o   ;
  wire [2:0]              ahbl_m30_hsize_mstr_o    ;
  wire                    ahbl_m30_hmastlock_mstr_o;
  wire [3:0]              ahbl_m30_hprot_mstr_o    ;
  wire [1:0]              ahbl_m30_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m30_hwdata_mstr_o   ;
  wire                    ahbl_m30_hwrite_mstr_o   ;
  wire                    ahbl_m30_hready_mstr_i   ;
  wire                    ahbl_m30_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m30_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_30 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m30_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m30_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m30_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m30_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m30_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m30_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m30_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m30_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m30_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m30_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m30_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m30_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m30_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[30]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[30]    ));
end

if (TOTAL_SLAVE_CNT > 31) begin : slv_31
  wire                    ahbl_m31_hsel_mstr_o     ;
  wire                    ahbl_m31_hready_mstr_o   ;
  wire [M_ADDR_WIDTH-1:0] ahbl_m31_haddr_mstr_o    ;
  wire [2:0]              ahbl_m31_hburst_mstr_o   ;
  wire [2:0]              ahbl_m31_hsize_mstr_o    ;
  wire                    ahbl_m31_hmastlock_mstr_o;
  wire [3:0]              ahbl_m31_hprot_mstr_o    ;
  wire [1:0]              ahbl_m31_htrans_mstr_o   ;
  wire [DATA_WIDTH-1:0]   ahbl_m31_hwdata_mstr_o   ;
  wire                    ahbl_m31_hwrite_mstr_o   ;
  wire                    ahbl_m31_hready_mstr_i   ;
  wire                    ahbl_m31_hresp_mstr_i    ;
  wire [DATA_WIDTH-1:0]   ahbl_m31_hrdata_mstr_i   ;

  lscc_ahbl_slave_dummy #(
    .DATA_WIDTH(DATA_WIDTH  ),
    .ADDR_WIDTH(M_ADDR_WIDTH))
  ahbl_slv_31 (
    .ahbl_hclk_i       (ahbl_hclk_i              ),
    .ahbl_hresetn_i    (ahbl_hresetn_i           ),
    .ahbl_hsel_i       (ahbl_m31_hsel_mstr_o     ),
    .ahbl_hready_i     (ahbl_m31_hready_mstr_o   ),
    .ahbl_haddr_i      (ahbl_m31_haddr_mstr_o    ),
    .ahbl_hburst_i     (ahbl_m31_hburst_mstr_o   ),
    .ahbl_hsize_i      (ahbl_m31_hsize_mstr_o    ),
    .ahbl_hmastlock_i  (ahbl_m31_hmastlock_mstr_o),
    .ahbl_hprot_i      (ahbl_m31_hprot_mstr_o    ),
    .ahbl_htrans_i     (ahbl_m31_htrans_mstr_o   ),
    .ahbl_hwdata_i     (ahbl_m31_hwdata_mstr_o   ),
    .ahbl_hwrite_i     (ahbl_m31_hwrite_mstr_o   ),
    .ahbl_hreadyout_o  (ahbl_m31_hready_mstr_i   ),
    .ahbl_hresp_o      (ahbl_m31_hresp_mstr_i    ),
    .ahbl_hrdata_o     (ahbl_m31_hrdata_mstr_i   ),
    .ahbl_slv_dummy_in (ahbl_slv_dummy_in[31]     ),
    .ahbl_slv_dummy_out(ahbl_slv_dummy_out[31]    ));
end

endgenerate


`include "dut_inst.v"

endmodule
`endif
