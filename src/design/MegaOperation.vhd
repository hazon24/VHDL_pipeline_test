----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.12.2026 08:48:56
-- Design Name: 
-- Module Name: MegaOperation - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MegaOperation is
    port (
        clk     : in  std_logic;
        reset   : in  std_logic;
        input_a : in  std_logic_vector(31 DOWNTO 0);
        input_b : in  std_logic_vector(31 DOWNTO 0);
        input_c : in  std_logic_vector(31 DOWNTO 0);
        result  : out std_logic_vector(31 DOWNTO 0)
    );
end MegaOperation;

architecture Behavioral of MegaOperation is

    component adder is
        port(
            input_a : in  unsigned(31 DOWNTO 0);
            input_b : in  unsigned(31 DOWNTO 0);
            result  : out unsigned(31 DOWNTO 0)
        );
    end component;

    component multiplier is
        port(
            input_a : in  unsigned(31 DOWNTO 0);
            input_b : in  unsigned(31 DOWNTO 0);
            result  : out unsigned(31 DOWNTO 0)
        );
    end component;

    signal inner_1 : std_logic_vector(31 DOWNTO 0);
    signal inner_2 : std_logic_vector(31 DOWNTO 0);
    signal inner_3 : std_logic_vector(31 DOWNTO 0);
    signal inner_4 : std_logic_vector(31 DOWNTO 0);
    signal inner_5 : std_logic_vector(31 DOWNTO 0);

begin

    multi_inst : multiplier
        port map(
            input_a                    => unsigned(input_a),
            input_b                    => unsigned(input_b),
            std_logic_vector(result)   => inner_1
        );

    flip_flop_1 : process(clk, reset)
    begin
        if reset = '1' then
            inner_2 <= (others => '0');
        elsif rising_edge(clk) then
            inner_2 <= inner_1;
        end if;
    end process;

    flip_flop_2 : process(clk, reset)
    begin
        if reset = '1' then
            inner_3 <= (others => '0');
        elsif rising_edge(clk) then
            inner_3 <= input_c;
        end if;
    end process;

    adder_inst : adder
        port map(
            input_a                    => unsigned(inner_2),
            input_b                    => unsigned(inner_3),
            std_logic_vector(result)   => inner_4
        );

    flip_flop_3 : process(clk, reset)
    begin
        if reset = '1' then
            inner_5 <= (others => '0');
        elsif rising_edge(clk) then
            inner_5 <= inner_4;
        end if;
    end process;

    result <= inner_5;

end Behavioral;