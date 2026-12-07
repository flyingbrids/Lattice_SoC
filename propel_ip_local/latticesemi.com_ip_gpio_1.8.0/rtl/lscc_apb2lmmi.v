// =============================================================================
// >>>>>>>>>>>>>>>>>>>>>>>>>>>>> COPYRIGHT NOTICE <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
// -----------------------------------------------------------------------------
//   Copyright (c) 2022 by Lattice Semiconductor Corporation
//   ALL RIGHTS RESERVED
// -----------------------------------------------------------------------------
//
//   Permission:
//
//      Lattice SG Pte. Ltd. grants permission to use this code
//      pursuant to the terms of the Lattice Reference Design License Agreement.
//
//
//   Disclaimer:
//
//      This VHDL or Verilog source code is intended as a design reference
//      which illustrates how these types of functions can be implemented.
//      It is the user's responsibility to verify their design for
//      consistency and functionality through the use of formal
//      verification methods.  Lattice provides no warranty
//      regarding the use or functionality of this code.
//
// -----------------------------------------------------------------------------
//
//                  Lattice SG Pte. Ltd.
//                  101 Thomson Road, United Square #07-02
//                  Singapore 307591
//
//
//                  TEL: 1-800-Lattice (USA and Canada)
//                       +65-6631-2000 (Singapore)
//                       +1-503-268-8001 (other locations)
//
//                  web: http://www.latticesemi.com/
//                  email: techsupport@latticesemi.com
//
// -----------------------------------------------------------------------------
//
// =============================================================================
//                         FILE DETAILS
// Project               :
// File                  :lscc_apb2lmmi.v
// Title                 :
// Dependencies          :
// Description           :
// =============================================================================
//                        REVISION HISTORY
// Version               : 1.0.0.
// Author(s)             : Rommel.Edillorana@latticesemi.com
// Mod. Date             : 11/9/2017 4:02:30 PM
// Changes Made          : Initial release.
// =============================================================================

`ifndef LSCC_APB2LMMI
`define LSCC_APB2LMMI
//==========================================================================
// Module : lscc_apb2lmmi
//==========================================================================
module lscc_apb2lmmi

#( //--begin_param--
//----------------------------
// Parameters
//----------------------------
parameter                     DATA_WIDTH = 32,    // Data width
parameter                     ADDR_WIDTH = 16,    // Address width
parameter                     REG_OUTPUT = 1      // enable registered output

) //--end_param--

( //--begin_ports--
//----------------------------
// Global Signals (Clock and Reset)
//----------------------------
input                         clk_i,               // apb clock
input                         rst_n_i,             // active low reset

//----------------------------
// APB Interface 
//----------------------------
input                         apb_penable_i,        // apb enable
input                         apb_psel_i,           // apb slave select
input                         apb_pwrite_i,         // apb write 1, read 0
input       [ADDR_WIDTH-1:0]  apb_paddr_i,          // apb address
input       [DATA_WIDTH-1:0]  apb_pwdata_i,         // apb write data

output reg                    apb_pready_o,         // apb ready
output reg                    apb_pslverr_o,        // apb slave error
output reg  [DATA_WIDTH-1:0]  apb_prdata_o,         // apb read data

//----------------------------
// LMMI-Extended Interface
//----------------------------
input                         lmmi_ready_i,         // slave is ready to start new transaction
input                         lmmi_rdata_valid_i,   // read transaction is complete
input                         lmmi_error_i,         // error indicator
input       [DATA_WIDTH-1:0]  lmmi_rdata_i,         // read data

output reg                    lmmi_request_o,       // start transaction
output reg                    lmmi_wr_rdn_o,        // write 1, read 0
output reg  [ADDR_WIDTH-1:0]  lmmi_offset_o,        // address/offset
output reg  [DATA_WIDTH-1:0]  lmmi_wdata_o,         // write data

output wire                   lmmi_resetn_o         // reset to LMMI inteface

); //--end_ports--



//--------------------------------------------------------------------------
//--- Local Parameters/Defines ---
//--------------------------------------------------------------------------
localparam                    ST_BUS_IDLE = 4'b0001; 
localparam                    ST_BUS_REQ  = 4'b0010;  // APB_SETUP
localparam                    ST_BUS_DAT  = 4'b0100;  // APB_ACCESS
localparam                    ST_BUS_WAIT = 4'b1000;
localparam                    SM_WIDTH    = 4;

//--------------------------------------------------------------------------
//--- Combinational Wire/Reg ---
//--------------------------------------------------------------------------

//--------------------------------------------------------------------------
//--- Registers ---
//--------------------------------------------------------------------------
reg         [SM_WIDTH-1:0]    bus_sm_ns;
reg         [SM_WIDTH-1:0]    bus_sm_cs;
    
assign lmmi_resetn_o =  rst_n_i;

generate
  if(REG_OUTPUT) begin
    reg                           lmmi_request_nxt;
    reg                           lmmi_wr_rdn_nxt ;
    reg         [ADDR_WIDTH-1:0]  lmmi_offset_nxt ;
    reg         [DATA_WIDTH-1:0]  lmmi_wdata_nxt  ;
    reg                           apb_pready_nxt  ;
    reg                           apb_pslverr_nxt ;
    reg         [DATA_WIDTH-1:0]  apb_prdata_nxt  ;
    //--------------------------------------------
    //-- Bus Statemachine --
    //--------------------------------------------
    always @* begin
      bus_sm_ns = bus_sm_cs;
      case(bus_sm_cs)
        ST_BUS_REQ : begin //2
          if(lmmi_ready_i) begin
            if(lmmi_wr_rdn_o) begin
              bus_sm_ns   = ST_BUS_WAIT;
            end
            else begin
              if(lmmi_rdata_valid_i)
                bus_sm_ns = ST_BUS_WAIT;
              else
                bus_sm_ns = ST_BUS_DAT;
            end
          end
          else begin
            bus_sm_ns = ST_BUS_REQ;
          end
        end
        ST_BUS_DAT : begin //4
          if(lmmi_rdata_valid_i)
            bus_sm_ns = ST_BUS_WAIT;
          else
            bus_sm_ns = ST_BUS_DAT;
        end
        ST_BUS_WAIT : begin //8
          bus_sm_ns   = ST_BUS_IDLE;
        end
        default : begin
          if(apb_psel_i && !apb_penable_i)
            bus_sm_ns = ST_BUS_REQ;
          else
            bus_sm_ns = ST_BUS_IDLE;
        end
      endcase
    end //--always @*--

    //--------------------------------------------
    //-- APB to LMMI conversion --
    //--------------------------------------------
    always @* begin
      lmmi_request_nxt = lmmi_request_o;
      lmmi_wr_rdn_nxt  = lmmi_wr_rdn_o ;
      lmmi_offset_nxt  = lmmi_offset_o ;
      lmmi_wdata_nxt   = lmmi_wdata_o  ;
      apb_pready_nxt   = apb_pready_o  ;
      apb_pslverr_nxt  = 1'b0          ;
      apb_prdata_nxt   = apb_prdata_o  ;
      case(bus_sm_cs)
        ST_BUS_REQ : begin //2
          if(lmmi_ready_i) begin
            if(apb_penable_i) begin
              lmmi_request_nxt = 1'b0;
            end
            else begin
              lmmi_request_nxt = 1'b1;
            end
            lmmi_wr_rdn_nxt  = 1'b0;
            if(lmmi_wr_rdn_o) begin
              apb_pready_nxt   = 1'b1;
            end
            else begin
              if(lmmi_rdata_valid_i && apb_penable_i) begin
                apb_pready_nxt  = 1'b1;
                apb_prdata_nxt  = lmmi_rdata_i;
                apb_pslverr_nxt = lmmi_error_i;
              end
            end
          end
        end
        ST_BUS_DAT : begin //4
          if(lmmi_rdata_valid_i && apb_penable_i) begin
            apb_pready_nxt   = 1'b1;
            apb_prdata_nxt   = lmmi_rdata_i;
            apb_pslverr_nxt  = lmmi_error_i;
          end
        end
        ST_BUS_WAIT : begin //8
          apb_pready_nxt     = 1'b0;
        end
        default : begin
          apb_pready_nxt     = 1'b0;
          if(apb_psel_i) begin
            lmmi_request_nxt = 1'b1;
            lmmi_wr_rdn_nxt  = apb_pwrite_i;
            lmmi_offset_nxt  = apb_paddr_i;
            lmmi_wdata_nxt   = apb_pwdata_i;
          end
          else begin
            lmmi_request_nxt = 1'b0;
            lmmi_wr_rdn_nxt  = 1'b0;
          end
        end
      endcase
    end //--always @*--

    //--------------------------------------------
    //-- Sequential block --
    //--------------------------------------------
    always @(posedge clk_i or negedge rst_n_i) begin
      if(~rst_n_i) begin
        bus_sm_cs <= ST_BUS_IDLE;
        /*AUTORESET*/
        // Beginning of autoreset for uninitialized flops
        apb_prdata_o <= {(1+(DATA_WIDTH-1)){1'b0}};
        apb_pready_o <= {1{1'b0}};
        apb_pslverr_o <= {1{1'b0}};
        lmmi_offset_o <= {(1+(ADDR_WIDTH-1)){1'b0}};
        lmmi_request_o <= {1{1'b0}};
        lmmi_wdata_o <= {(1+(DATA_WIDTH-1)){1'b0}};
        lmmi_wr_rdn_o <= {1{1'b0}};
        // End of automatics
      end
      else begin
        bus_sm_cs    <= bus_sm_ns;
        lmmi_request_o <= lmmi_request_nxt;
        lmmi_wr_rdn_o  <= lmmi_wr_rdn_nxt ;
        lmmi_offset_o  <= lmmi_offset_nxt ;
        lmmi_wdata_o   <= lmmi_wdata_nxt  ;
        apb_pready_o   <= apb_pready_nxt  ;
        apb_pslverr_o  <= apb_pslverr_nxt ;
        apb_prdata_o   <= apb_prdata_nxt  ;
      end
    end //--always @(posedge clk_i or negedge rst_n_i)--
  end // REG_OUTPUT == 1

  else begin // REG_OUTPUT == 0
    //--------------------------------------------
    //-- Bus Statemachine --
    //--------------------------------------------
    always @* begin
      bus_sm_ns = bus_sm_cs;
      case(bus_sm_cs)
        ST_BUS_IDLE : begin
          if(apb_psel_i)
            bus_sm_ns = ST_BUS_REQ;
          else
            bus_sm_ns = ST_BUS_IDLE;
        end
        ST_BUS_REQ : begin
          if(lmmi_ready_i) 
            if ((~apb_pwrite_i && ~lmmi_rdata_valid_i))
              bus_sm_ns = ST_BUS_DAT;
            else  // Write access will go to IDLE when ready
              bus_sm_ns = ST_BUS_IDLE;
          else
            bus_sm_ns = ST_BUS_REQ;
        end
        ST_BUS_DAT : begin
          if (apb_penable_i && (~apb_pwrite_i && lmmi_rdata_valid_i))
            bus_sm_ns = ST_BUS_IDLE;
          else
            bus_sm_ns = ST_BUS_DAT;
        end
        default : begin
          bus_sm_ns = ST_BUS_IDLE;
        end
      endcase
    end //--always @*--

    //--------------------------------------------
    //-- LMMI request --
    //--------------------------------------------
    always @* begin  
      lmmi_request_o = (bus_sm_ns == ST_BUS_REQ);
      lmmi_wr_rdn_o  = apb_pwrite_i;
      lmmi_offset_o  = apb_paddr_i;
      lmmi_wdata_o   = apb_pwdata_i;
    end //--always @*--

    //--------------------------------------------
    //-- APB outputs --
    //--------------------------------------------
    always @* begin
      apb_prdata_o  = lmmi_rdata_i;
      apb_pslverr_o = lmmi_rdata_valid_i && lmmi_error_i;
      if (apb_pwrite_i) begin
        apb_pready_o  = lmmi_ready_i;
      end
      else begin
        apb_pready_o  = lmmi_ready_i && lmmi_rdata_valid_i;
      end
    end //--always @*--

    //--------------------------------------------
    //-- Sequential block --
    //--------------------------------------------
    always @(posedge clk_i or negedge rst_n_i) begin
      if(~rst_n_i) begin
        bus_sm_cs <= ST_BUS_IDLE;
      end
      else begin
        bus_sm_cs <= bus_sm_ns;
      end
    end //--always @(posedge clk_i or negedge rst_n_i)--
  end // REG_OUTPUT == 0
endgenerate

//--------------------------------------------------------------------------
//--- Module Instantiation ---
//--------------------------------------------------------------------------



endmodule //--lscc_apb2lmmi--
`endif
