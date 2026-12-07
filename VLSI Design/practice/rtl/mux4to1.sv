/*
VHDL Version

library ieee;
use ieee.std_logic_1164.all;
entity mux4 is
 port(
 a_i : in std_logic_vector(7 downto 0);
 b_i : in std_logic_vector(7 downto 0);
 c_i : in std_logic_vector(7 downto 0);
 d_i : in std_logic_vector(7 downto 0);
 sel_i : in std_logic_vector(1 downto 0);
 y_o : out std_logic_vector(7 downto 0);
 zero_o : out std_logic
 );
end entity mux4;
architecture rtl of mux4 is
 signal y : std_logic_vector(7 downto 0);
begin
 with sel_i select
    y <= a_i when "00",
    b_i when "01",
    c_i when "10",
    d_i when others;
 y_o <= y;
 zero_o <= '1' when y = x"00" else '0';
end architecture rtl;
*/

// SV Version
`default_nettype none
module mux4to1(
    input logic [7:0] a_i,
    input logic [7:0] b_i,
    input logic [7:0] c_i,
    input logic [7:0] d_i,
    input logic [1:0] sel_i,
    output logic [7:0] y_o,
    output logic zero_o
);

always_comb begin
    unique case (sel_i)
        2'b00: y_o = a_i;
        2'b01: y_o = b_i;
        2'b10: y_o = c_i;
        2'b11: y_o = d_i;
        default: y_o = d_i;
    endcase
end


assign zero_o = (y_o == 8'h00);


endmodule

`default_nettype wire