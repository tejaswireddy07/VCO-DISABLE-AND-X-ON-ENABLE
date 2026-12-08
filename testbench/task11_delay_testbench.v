`timescale 1ns / 1ps

`ifdef PRE_SYNTH_SIM
   `include "vsdbabysoc.v"
   `include "avsddac.v"
   `include "avsdpll.v"
   `include "rvmyth.v"
   `include "clk_gate.v"
`endif

module vsdbabysoc_tb;

   reg reset;
   reg VCO_IN;
   reg ENb_CP;
   reg ENb_VCO;
   reg REF;

   reg real VREFL;
   reg real VREFH;
   wire real OUT;

   vsdbabysoc uut (
      .OUT(OUT),
      .reset(reset),
      .VCO_IN(VCO_IN),
      .ENb_CP(ENb_CP),
      .ENb_VCO(ENb_VCO),
      .REF(REF),
      .VREFH(VREFH)
   );

   initial begin
      $dumpfile("vco_delay.vcd");
      $dumpvars(0, vsdbabysoc_tb);
   end

   initial begin
      reset = 0;
      VREFL = 0.0;
      VREFH = 3.3;
      REF = 0;
      VCO_IN = 0;
      ENb_VCO = 0;

      #20 reset = 1;
      #100 reset = 0;
   end

   initial begin
      forever #100 REF = ~REF;
   end

   initial begin
      forever #(83.33/2) VCO_IN = ~VCO_IN;
   end

   initial begin
           #1 ENb_VCO = 1;
           #169 ENb_VCO = 0;

      #500 $finish;
   end

endmodule
