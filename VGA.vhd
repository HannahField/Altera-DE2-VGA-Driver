library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;



entity VGA is
    port (
    CLK : in std_logic;
	 
    RED : out std_logic_vector(9 downto 0) := "0000000000";
    BLUE : out std_logic_vector(9 downto 0):= "0000000000";
    GREEN : out std_logic_vector(9 downto 0):= "0000000000";
	 
    HSYNC : out std_logic := '1';
    VSYNC : out std_logic := '1';
	 
	 VCLK : out std_logic;
	 SYNC : out std_logic := '0';
	 BLANK : out std_logic := '1');
    
end VGA;

architecture Behavioral of VGA is

    signal HCNT : integer := 0;
    signal VCNT : integer := 0;
    
    
    constant HV : integer := 800;
    constant HF : integer := HV + 56;
    constant HS : integer := HF + 120;
    constant HB : integer := HS + 64;
    
    constant VV : integer := 600;
    constant VF : integer := VV + 37;
    constant VS : integer := VF + 6;
    constant VB : integer := VS + 23;
	 
	 
    

begin
    
   VSYNC <= '0' when (VCNT >= VF and VCNT < VS) else '1';
   HSYNC <= '0' when (HCNT >= HF and HCNT < HS) else '1';
   VCLK <= not CLK;
   BLANK <= '1' when (HCNT < HV and VCNT < VV) else '0';
	
	
   GREEN <= "0000000000" when (HCNT < HV and VCNT < VV) else "0000000000";
   RED <= "1111111111" when (HCNT < HV and VCNT < VV) else "0000000000";
   BLUE <= "1111111111" when (HCNT < HV and VCNT < VV) else "0000000000";

process (CLK)

    
begin

if rising_edge(CLK) then
	if (HCNT = HB) then
		HCNT <= 0;
		if (VCNT = VB) then
			VCNT <= 0;
		else
			VCNT <= VCNT + 1;
		end if;
	else
		HCNT <= HCNT + 1;
	end if;
	
end if;

end process;


end Behavioral;