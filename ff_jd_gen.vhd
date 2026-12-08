----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22.09.2025 14:24:40
-- Design Name: 
-- Module Name: ff_jd_pipo_gen - ff_jd_pipo_gen_arch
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ff_jd_gen is
generic (Bus_width : integer := 8);
    Port ( D : in STD_LOGIC_VECTOR(Bus_width-1 downto 0);
           Q : out STD_LOGIC_VECTOR(Bus_width-1 downto 0);
           CLK : in STD_LOGIC;
           EN : in STD_LOGIC;
           RESET : in STD_LOGIC);
end ff_jd_gen;

architecture ff_jd_gen_arch of ff_jd_gen is
signal temp : STD_LOGIC_VECTOR (Bus_width-1 downto 0);

begin
p1: process (CLK, RESET)--A modifier parceque pas optimum (D, CLK, EN, RESET)
begin
    if (RESET ='1') then temp <= (others => '0');--alternative x"00";
    elsif (CLK'event and CLK ='1') --alternative rising_edge(CLK)
    then    
        if (EN ='1') then temp <= D; 
        end if;
    end if;     
end process;
Q <= temp; 

end ff_jd_gen_arch;
