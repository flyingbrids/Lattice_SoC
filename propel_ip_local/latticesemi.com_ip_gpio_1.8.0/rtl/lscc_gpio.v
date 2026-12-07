// =============================================================================
// >>>>>>>>>>>>>>>>>>>>>>>>> COPYRIGHT NOTICE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
// -----------------------------------------------------------------------------
// Copyright (c) 2022 by Lattice Semiconductor Corporation
// ALL RIGHTS RESERVED
// --------------------------------------------------------------------
//
// Permission:
//
// Lattice SG Pte. Ltd. grants permission to use this code
// pursuant to the terms of the Lattice Reference Design License Agreement.
//
//
// Disclaimer:
//
// This VHDL or Verilog source code is intended as a design reference
// which illustrates how these types of functions can be implemented.
// It is the user's responsibility to verify their design for
// consistency and functionality through the use of formal
// verification methods. Lattice provides no warranty
// regarding the use or functionality of this code.
//
// -----------------------------------------------------------------------------
//
//                     Lattice SG Pte. Ltd.
//                     101 Thomson Road, United Square #07-02
//                     Singapore 307591
//
//
//                     TEL: 1-800-Lattice (USA and Canada)
//                     +65-6631-2000 (Singapore)
//                     +1-503-268-8001 (other locations)
//
//                     web: http://www.latticesemi.com/
//                     email: techsupport@latticesemi.com
//
// -----------------------------------------------------------------------------
//
// =============================================================================
// FILE DETAILS
// Project : <GPIO>
// File : lscc_gpio.v
// Title :
// Dependencies : 1.
//              : 2.
// Description :
// =============================================================================
// REVISION HISTORY
// Version : 1.0
// Author(s) : TP
// Mod. Date : 07/11/2019
// Changes Made : Initial version of RTL
// -----------------------------------------------------------------------------
// Version : 1.1
// Author(s) :
// Mod. Date :
// Changes Made :
// =============================================================================

`timescale 1ns / 10ps

module lscc_gpio #(
  parameter			FAMILY			  = "LIFCL",
  parameter integer OFFSET_WIDTH      = 4,
  parameter         DIRECTION_DEF_VAL = "FFFFFFFF",
  parameter integer IO_LINES_COUNT    = 32,
  parameter         INT_TYPE          = 32'h00000000, // 0 = Edge Interrupt, 1 = Level Interrupt
  parameter         INT_METHOD        = 32'h00000000, // if (INT_TYPE = 0) then 0 = Rising Edge, 1 = Falling Edge,
                                                      // else 0 = High Level, 1 = Low Level
  parameter         INT_ENABLE        = 32'h00000000,
  parameter         OUT_RESET_VAL     = "FFFFFFFF",
  parameter 	    EXTERNAL_BUF      =  0,       // 1: Remove IO Buffer, 0: Keep IO Buffer (Default - compatible with previous release)
  parameter         IF_USER_INTF      = "LMMI",		  // Interface type "LMMI" "AHBL" or "APB"
  parameter			ADDR_WIDTH         = 6	          // Width of Address signal in the I/F
) // parameters
(
  // LMMI Interface
  input                       clk_i,
  input                       resetn_i,
  input  [IO_LINES_COUNT-1:0] lmmi_wdata_i,
  output [IO_LINES_COUNT-1:0] lmmi_rdata_o,
  output                      lmmi_rdata_valid_o,
  output                      lmmi_ready_o,
  input                       lmmi_wr_rdn_i,
  input  [OFFSET_WIDTH-1:0]   lmmi_offset_i,
  input                       lmmi_request_i,
  output                      int_o,

    //APB Interface
  input                       apb_penable_i,
  input                       apb_psel_i,
  input                       apb_pwrite_i,
  input  [ADDR_WIDTH-1:0]     apb_paddr_i,
  input  [31:0] 			  apb_pwdata_i,

  output                      apb_pready_o,
  output                      apb_pslverr_o,
  output reg [31:0]			  apb_prdata_o,

   // IP Core Interface
  input  [IO_LINES_COUNT-1:0] gpio_i,
  output [IO_LINES_COUNT-1:0] gpio_o,
  output [IO_LINES_COUNT-1:0] gpio_en_o,
  inout  [IO_LINES_COUNT-1:0] gpio_io
  


);  // ports

  wire [IO_LINES_COUNT-1:0] lmmi_wdata_w;
  wire [IO_LINES_COUNT-1:0] lmmi_rdata_w;
  wire                      lmmi_rdata_valid_w;
  wire                      lmmi_ready_w;
  wire                      lmmi_wr_rdn_w;
  wire   [OFFSET_WIDTH-1:0] lmmi_offset_w;
  wire                      lmmi_request_w;
  wire                      lmmi_resetn_w;
  
  
  wire [ADDR_WIDTH-1:0]         apb_lmmi_offset_w;
  
  wire [IO_LINES_COUNT-1:0] apb_prdata_w;

generate
if (FAMILY == "iCE40UP") begin
  (* LSC_IP_SC_gpio *)
  lscc_gpio_lmmi #(
    .FAMILY           (FAMILY			),
    .OFFSET_WIDTH     (OFFSET_WIDTH     ),
    .DIRECTION_DEF_VAL(DIRECTION_DEF_VAL),
    .IO_LINES_COUNT   (IO_LINES_COUNT   ),
    .INT_TYPE         (INT_TYPE         ), // 0 = Edge Interrupt, 1 = Level Interrupt
    .INT_METHOD       (INT_METHOD       ), // if (INT_TYPE = 0) then 0 = Rising Edge, 1 = Falling Edge,
    .INT_ENABLE       (INT_ENABLE       ),
    .OUT_RESET_VAL    (OUT_RESET_VAL    ),
	.EXTERNAL_BUF     (EXTERNAL_BUF     ),
	.IF_USER_INTF     (IF_USER_INTF     )
  ) lscc_gpio_lmmi_0// parameters
  (
    .clk_i             (clk_i            ),
    .resetn_i          (resetn_i          ),
    // LMMI Interface
    .lmmi_wdata_i      (lmmi_wdata_w      ),
    .lmmi_rdata_o      (lmmi_rdata_w      ),
    .lmmi_rdata_valid_o(lmmi_rdata_valid_w),
    .lmmi_ready_o      (lmmi_ready_w      ),
    .lmmi_wr_rdn_i     (lmmi_wr_rdn_w     ),
    .lmmi_offset_i     (lmmi_offset_w     ),
    .lmmi_request_i    (lmmi_request_w    ),
    .int_o             (int_o             ),
	.gpio_i            (gpio_i            ),
	.gpio_o            (gpio_o            ),
	.gpio_en_o         (gpio_en_o         ),
    .gpio_io           (gpio_io           )
  );  // ports
end
else begin
  (* LSC_IP_SC_HT_gpio_cnx *)
  lscc_gpio_lmmi #(
    .FAMILY           (FAMILY			),
    .OFFSET_WIDTH     (OFFSET_WIDTH     ),
    .DIRECTION_DEF_VAL(DIRECTION_DEF_VAL),
    .IO_LINES_COUNT   (IO_LINES_COUNT   ),
    .INT_TYPE         (INT_TYPE         ), // 0 = Edge Interrupt, 1 = Level Interrupt
    .INT_METHOD       (INT_METHOD       ), // if (INT_TYPE = 0) then 0 = Rising Edge, 1 = Falling Edge,
    .INT_ENABLE       (INT_ENABLE       ),
    .OUT_RESET_VAL    (OUT_RESET_VAL    ),
	.EXTERNAL_BUF     (EXTERNAL_BUF     ),
	.IF_USER_INTF     (IF_USER_INTF     )
  ) lscc_gpio_lmmi_0// parameters
  (
    .clk_i             (clk_i            ),
    .resetn_i          (resetn_i          ),
    // LMMI Interface
    .lmmi_wdata_i      (lmmi_wdata_w      ),
    .lmmi_rdata_o      (lmmi_rdata_w      ),
    .lmmi_rdata_valid_o(lmmi_rdata_valid_w),
    .lmmi_ready_o      (lmmi_ready_w      ),
    .lmmi_wr_rdn_i     (lmmi_wr_rdn_w     ),
    .lmmi_offset_i     (lmmi_offset_w     ),
    .lmmi_request_i    (lmmi_request_w    ),
    .int_o             (int_o             ),
	.gpio_i            (gpio_i            ),
	.gpio_o            (gpio_o            ),
	.gpio_en_o         (gpio_en_o         ),
    .gpio_io           (gpio_io           )
  );  // ports
end
endgenerate


generate
  if(IF_USER_INTF == "LMMI") begin
    assign lmmi_wdata_w   = lmmi_wdata_i;
    assign lmmi_wr_rdn_w  = lmmi_wr_rdn_i;
    assign lmmi_offset_w  = lmmi_offset_i;
    assign lmmi_request_w = lmmi_request_i;

    assign lmmi_rdata_o       = lmmi_rdata_w;
    assign lmmi_rdata_valid_o = lmmi_rdata_valid_w;
    assign lmmi_ready_o       = lmmi_ready_w;
  end
  else if(IF_USER_INTF == "APB") begin
    lscc_apb2lmmi # (
      .DATA_WIDTH (IO_LINES_COUNT),
      .ADDR_WIDTH (ADDR_WIDTH),
      .REG_OUTPUT (1)
    )
    lscc_apb2lmmi_0
    (
      .clk_i  (clk_i),
      .rst_n_i(resetn_i),
    //----------------------------
    // APB Interface
    //----------------------------
      .apb_penable_i(apb_penable_i),
      .apb_psel_i   (apb_psel_i),
      .apb_pwrite_i (apb_pwrite_i),
      .apb_paddr_i  (apb_paddr_i),
      .apb_pwdata_i (apb_pwdata_i[IO_LINES_COUNT-1:0]),
      .apb_pready_o (apb_pready_o),
      .apb_pslverr_o(apb_pslverr_o),
      .apb_prdata_o (apb_prdata_w),

    //----------------------------
    // LMMI-Extended Interface
    //----------------------------
      .lmmi_ready_i      (lmmi_ready_w),
      .lmmi_rdata_valid_i(lmmi_rdata_valid_w),
      .lmmi_error_i      (1'b0),
      .lmmi_rdata_i      (lmmi_rdata_w),

      .lmmi_request_o    (lmmi_request_w),
      .lmmi_wr_rdn_o     (lmmi_wr_rdn_w),
      .lmmi_offset_o     (apb_lmmi_offset_w),
      .lmmi_wdata_o      (lmmi_wdata_w),
      .lmmi_resetn_o     (lmmi_resetn_w)
    );
    assign lmmi_offset_w = apb_lmmi_offset_w[OFFSET_WIDTH+1:2];
	always@* begin
		if(IO_LINES_COUNT <= 31) begin
			apb_prdata_o = {{(32-IO_LINES_COUNT){1'b0}}, apb_prdata_w};
		end
		else if (IO_LINES_COUNT == 32) begin
			apb_prdata_o = apb_prdata_w;
		end
	end
  end
endgenerate

endmodule

