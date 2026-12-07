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
// File : lscc_gpio_lmmi.v
// Title :
// Dependencies : 1.
//              : 2.
// Description :
// =============================================================================
// REVISION HISTORY
// Version : 1.0
// Author(s) : TP
// Mod. Date : 02/01/2018
// Changes Made : Initial version of RTL
// -----------------------------------------------------------------------------
// Version : 1.1
// Author(s) :
// Mod. Date :
// Changes Made :
// =============================================================================

`timescale 1ns / 10ps

module lscc_gpio_lmmi #(
  parameter			FAMILY			  = "LIFCL",
  parameter integer OFFSET_WIDTH     = 4,
  parameter         DIRECTION_DEF_VAL = "FFFFFFFF",
  parameter integer IO_LINES_COUNT   = 32,
  parameter         INT_TYPE         = 32'h00000000, // 0 = Edge Interrupt, 1 = Level Interrupt
  parameter         INT_METHOD       = 32'h00000000, // if (INT_TYPE = 0) then 0 = Rising Edge, 1 = Falling Edge,
                                                     // else 0 = High Level, 1 = Low Level
  parameter         INT_ENABLE       = 32'h00000000,
  parameter         OUT_RESET_VAL    = "FFFFFFFF"  ,
  parameter         EXTERNAL_BUF     = 0,
  parameter         IF_USER_INTF     = "LMMI"
) // parameters
(
  // LMMI Interface
    // LMMI System Signals
  input                        clk_i,
  input                        resetn_i,
      // LMMI Write Signals
  input   [IO_LINES_COUNT-1:0] lmmi_wdata_i,
      // LMMI Read Signals
  output  [IO_LINES_COUNT-1:0] lmmi_rdata_o,
  output                       lmmi_rdata_valid_o,
      // LMMI Controll Signals
  output                       lmmi_ready_o,
  input                        lmmi_wr_rdn_i,
  input     [OFFSET_WIDTH-1:0] lmmi_offset_i,
  input                        lmmi_request_i,
  // Lattice Interrupt Interface (LINTR)
  output                       int_o,
  // IP Core Interface
  input  [IO_LINES_COUNT-1:0] gpio_i,
  output [IO_LINES_COUNT-1:0] gpio_o,
  output [IO_LINES_COUNT-1:0] gpio_en_o,
  inout   [IO_LINES_COUNT-1:0] gpio_io
);  // ports

function [31:0] convert_str_to_bitvector;
  input reg [63:0] string_argument;
  integer i;
  reg [ 3:0] temp_bitvector;
  reg [31:0] result_bitvector;
  reg [63:0] string_arg;
begin
  result_bitvector = 32'h00000000;
  string_arg = string_argument;
  for (i = 0; i<8; i=i+1) begin
    case (string_arg[7:0])
      8'h30: temp_bitvector = 'h0;
      8'h31: temp_bitvector = 'h1;
      8'h32: temp_bitvector = 'h2;
      8'h33: temp_bitvector = 'h3;
      8'h34: temp_bitvector = 'h4;
      8'h35: temp_bitvector = 'h5;
      8'h36: temp_bitvector = 'h6;
      8'h37: temp_bitvector = 'h7;
      8'h38: temp_bitvector = 'h8;
      8'h39: temp_bitvector = 'h9;
      8'h41: temp_bitvector = 'hA;
      8'h42: temp_bitvector = 'hB;
      8'h43: temp_bitvector = 'hC;
      8'h44: temp_bitvector = 'hD;
      8'h45: temp_bitvector = 'hE;
      8'h46: temp_bitvector = 'hF;
      8'h61: temp_bitvector = 'ha;
      8'h62: temp_bitvector = 'hb;
      8'h63: temp_bitvector = 'hc;
      8'h64: temp_bitvector = 'hd;
      8'h65: temp_bitvector = 'he;
      8'h66: temp_bitvector = 'hf;
      default: temp_bitvector = 4'hf;
    endcase
    result_bitvector = {temp_bitvector,result_bitvector[31:4]};
    string_arg = string_arg >> 8;
    convert_str_to_bitvector = result_bitvector;
  end
end
endfunction

localparam [31:0] DIRECTION_DEF_VAL_BITVEC = convert_str_to_bitvector(DIRECTION_DEF_VAL);
localparam [31:0] OUT_RESET_VAL_BITVEC     = convert_str_to_bitvector(OUT_RESET_VAL);

//Addresses of Registers
localparam RD_DATA_REG_ADDR    = 4'b0000;
localparam WR_DATA_REG_ADDR    = 4'b0001;
localparam SET_DATA_REG_ADDR   = 4'b0010;
localparam CLEAR_DATA_REG_ADDR = 4'b0011;
localparam DIRECTION_REG_ADDR  = 4'b0100;
localparam INT_TYPE_REG_ADDR   = 4'b0101;
localparam INT_METHOD_REG_ADDR = 4'b0110;
localparam INT_STATUS_REG_ADDR = 4'b0111;
localparam INT_ENABLE_REG_ADDR = 4'b1000;
localparam INT_SET_REG_ADDR    = 4'b1001;

genvar i;

reg  [IO_LINES_COUNT-1:0] lmmi_rdata_r;
reg                        lmmi_rdata_valid_r;
reg   [IO_LINES_COUNT-1:0] int_status_r; //  Interrupt Status Register
                                         //  "write 1 to clear the corresponding bit"
reg   [IO_LINES_COUNT-1:0] int_type_r;
reg   [IO_LINES_COUNT-1:0] int_method_r;
reg   [IO_LINES_COUNT-1:0] int_enable_r;
reg   [IO_LINES_COUNT-1:0] direction_r;
wire  [IO_LINES_COUNT-1:0] tristate_w;
wire  [IO_LINES_COUNT-1:0] gpio_in;
reg   [IO_LINES_COUNT-1:0] gpio_in_r;
reg   [IO_LINES_COUNT-1:0] gpio_in_dr0;
reg   [IO_LINES_COUNT-1:0] gpio_in_dr1;
reg   [IO_LINES_COUNT-1:0] gpio_out_r;

reg   [IO_LINES_COUNT-1:0] int_status_next_r;
reg   [IO_LINES_COUNT-1:0] rising_edge_det_r;
reg   [IO_LINES_COUNT-1:0] falling_edge_det_r;

wire  [IO_LINES_COUNT-1:0] lmmi_wdata_w;
wire                       lmmi_wr_rdn_w;
wire    [OFFSET_WIDTH-1:0] lmmi_offset_w;
wire                       lmmi_request_w;
wire                       lmmi_ready_w;

// lmmi_ready output generation
wire                       write_enable_w;
wire                       read_enable_w;


assign lmmi_rdata_o       = lmmi_rdata_r;
assign lmmi_rdata_valid_o = lmmi_rdata_valid_r;
assign lmmi_ready_o       = lmmi_ready_w;
assign int_o              = | (int_status_r & int_enable_r);
assign tristate_w         = ~direction_r;
//assign gpio_o             = gpio_out_r & (~direction_r);

assign lmmi_wdata_w       = lmmi_wdata_i;
assign lmmi_wr_rdn_w      = lmmi_wr_rdn_i;
assign lmmi_offset_w      = lmmi_offset_i;
assign lmmi_request_w     = lmmi_request_i;
assign lmmi_ready_w       = 1'b1;

assign write_enable_w     = ((lmmi_ready_w   == 1'b1) &&
                             (lmmi_wr_rdn_w  == 1'b1) &&
                             (lmmi_request_w == 1'b1)) ? 1'b1 : 1'b0;

assign read_enable_w      = ((lmmi_ready_w   == 1'b1) &&
                             (lmmi_wr_rdn_w  == 1'b0) &&
                             (lmmi_request_w == 1'b1)) ? 1'b1 : 1'b0;


//LMMI write
  always @(posedge clk_i) begin
    if (resetn_i == 1'b0) begin
      int_type_r   <= INT_TYPE;
      int_method_r <= INT_METHOD;
      int_enable_r <= INT_ENABLE;
      direction_r  <= DIRECTION_DEF_VAL_BITVEC[IO_LINES_COUNT-1:0];
      gpio_out_r   <= OUT_RESET_VAL_BITVEC[IO_LINES_COUNT-1:0];
      int_status_r <= {IO_LINES_COUNT{1'b0}};
    end // lmmi_resetn
    else begin
      int_status_r <= int_status_r | int_status_next_r;
      if (write_enable_w == 1'b1) begin
        case (lmmi_offset_w)
          WR_DATA_REG_ADDR: begin
            gpio_out_r   <= lmmi_wdata_w[IO_LINES_COUNT-1:0];
          end
          SET_DATA_REG_ADDR: begin
            gpio_out_r   <= gpio_out_r | lmmi_wdata_w[IO_LINES_COUNT-1:0];
          end
          CLEAR_DATA_REG_ADDR: begin
            gpio_out_r   <= gpio_out_r & (~lmmi_wdata_w[IO_LINES_COUNT-1:0]);
          end
          DIRECTION_REG_ADDR: begin
            direction_r   <= lmmi_wdata_w[IO_LINES_COUNT-1:0];
          end
          INT_ENABLE_REG_ADDR: begin
            int_enable_r <= lmmi_wdata_w[IO_LINES_COUNT-1:0];
          end
          INT_TYPE_REG_ADDR: begin
            int_type_r   <= lmmi_wdata_w[IO_LINES_COUNT-1:0];
          end
          INT_METHOD_REG_ADDR: begin
            int_method_r <= lmmi_wdata_w[IO_LINES_COUNT-1:0];
          end
          INT_SET_REG_ADDR: begin
            int_status_r <= int_status_r | lmmi_wdata_w[IO_LINES_COUNT-1:0] | int_status_next_r;
          end
          INT_STATUS_REG_ADDR: begin
            int_status_r <= (int_status_r & (~lmmi_wdata_w[IO_LINES_COUNT-1:0])) | int_status_next_r;
          end
          default: begin //other address is ignored
          end
        endcase
      end // if write_enable_w
    end // posedge clk_i
  end//always

// LMMI rdata
if (IF_USER_INTF == "LMMI") begin : if_lmmi
  always @(posedge clk_i) begin
    if (resetn_i == 1'b0) begin
      lmmi_rdata_r       <= {IO_LINES_COUNT{1'b0}};
      lmmi_rdata_valid_r <= 1'b0;
    end
    else begin
      if(read_enable_w == 1'b1) begin
            lmmi_rdata_valid_r <= 1'b1;
        case (lmmi_offset_w)
          RD_DATA_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] <= gpio_in_dr1;
          end
          WR_DATA_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] <= gpio_out_r;
          end
          DIRECTION_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] <= direction_r;
          end
          INT_ENABLE_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] <= int_enable_r;
          end
          INT_TYPE_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] <= int_type_r;
          end
          INT_METHOD_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] <= int_method_r;
          end
          INT_STATUS_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] <= int_status_r;
          end
          default: begin
            lmmi_rdata_r <= {IO_LINES_COUNT{1'b0}};
          end // default
        endcase
      end
      else begin
        lmmi_rdata_valid_r <= 1'b0;
      end
    end
  end // always
end
else begin
  always @(*) begin : if_apb
      lmmi_rdata_r = {IO_LINES_COUNT{1'b0}};
      if(read_enable_w == 1'b1) begin
            lmmi_rdata_valid_r = 1'b1;
        case (lmmi_offset_w)
          RD_DATA_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] = gpio_in_dr1;
          end
          WR_DATA_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] = gpio_out_r;
          end
          DIRECTION_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] = direction_r;
          end
          INT_ENABLE_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] = int_enable_r;
          end
          INT_TYPE_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] = int_type_r;
          end
          INT_METHOD_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] = int_method_r;
          end
          INT_STATUS_REG_ADDR: begin
            lmmi_rdata_r[IO_LINES_COUNT-1:0] = int_status_r;
          end
          default: begin
            lmmi_rdata_r = {IO_LINES_COUNT{1'b0}};
          end // default
        endcase
      end
      else begin
        lmmi_rdata_valid_r = 1'b0;
      end
  end
end

always @( posedge clk_i ) begin
  if (resetn_i == 1'b0) begin
    gpio_in_r <= {IO_LINES_COUNT{1'b0}};
    gpio_in_dr0 <= {IO_LINES_COUNT{1'b0}};
    gpio_in_dr1 <= {IO_LINES_COUNT{1'b0}};
  end
  else begin
    // Added double register to mitigate metastability
//    gpio_in_r <= gpio_in;
    gpio_in_dr0 <= gpio_in;
    gpio_in_dr1 <= gpio_in_dr0;
    gpio_in_r   <= gpio_in_dr1; // gpio_in_r is used for checking the edge
  end
end // always


generate
for(i = 0; i < IO_LINES_COUNT; i=i+1) begin

	if (EXTERNAL_BUF == 0) begin
		if (FAMILY == "iCE40UP") begin
			assign	gpio_in[i] = (tristate_w[i])? gpio_io[i]:gpio_out_r[i];
		end
		else begin
			BB u_BB_data(
			.B                    (gpio_io[i]),
			.I                    (gpio_out_r[i]),
			.T                    (tristate_w[i]),
			.O                    (gpio_in[i])
		);
		end
	end 
	else begin
		assign gpio_in[i] = gpio_i[i];
		assign gpio_o[i] = gpio_out_r[i];
		assign gpio_en_o[i] = tristate_w[i];
	end

  always @( * ) begin
    int_status_next_r[i] = 1'b0;
    if(direction_r[i] == 1'b0) begin //current pin is input and interrupt is enabled
      if(int_type_r[i] == 1'b0) begin //interrupt type = edge
        if(int_method_r[i] == 1'b1) begin
          if(rising_edge_det_r[i] == 1'b1) begin
            int_status_next_r[i] = 1'b1;
          end
		  else begin
            int_status_next_r[i] = 1'b0;
		  end
        end
        else if(falling_edge_det_r[i] == 1'b1) begin
          int_status_next_r[i] = 1'b1;
        end
		else begin
          int_status_next_r[i] = 1'b0;
		end
      end
      else begin                      //interrupt type = level
        if(int_method_r[i] == 1'b1) begin
          if(gpio_in_dr1[i] == 1'b1) begin //High level interrupt
            int_status_next_r[i] = 1'b1;
          end
		  else begin
            int_status_next_r[i] = 1'b0;
		  end
        end
        else if(gpio_in_dr1[i] == 1'b0) begin //Low level interrupt
          int_status_next_r[i] = 1'b1;
        end
        else begin
          int_status_next_r[i] = 1'b0;
        end
      end
    end
    else begin
      int_status_next_r[i] = 1'b0;
    end
  end // always

  always @( * ) begin
    if((gpio_in_r[i] == 1'b0) && (gpio_in_dr1[i] == 1'b1)) begin
      rising_edge_det_r[i] = 1'b1;
    end
    else begin
      rising_edge_det_r[i] = 1'b0;
    end

    if((gpio_in_r[i] == 1'b1) && (gpio_in_dr1[i] == 1'b0)) begin
      falling_edge_det_r[i] = 1'b1;
    end
    else begin
      falling_edge_det_r[i] = 1'b0;
    end
  end // always
end
endgenerate

endmodule
