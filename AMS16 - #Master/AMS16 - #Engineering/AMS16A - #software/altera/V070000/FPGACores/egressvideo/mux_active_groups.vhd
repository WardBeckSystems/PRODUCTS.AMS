LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY mux_active_groups IS
		PORT(
		
		group_enable					: in	STD_LOGIC_vector(3 downto 0);
		chnl_active_hd				: out	STD_LOGIC_vector(15 downto 0);
		chnl_active_sd				: out	STD_LOGIC_vector(4 downto 0));
		
END mux_active_groups;

ARCHITECTURE a OF mux_active_groups IS
	
	
BEGIN
process(group_enable)
begin
if group_enable="0001" then
chnl_active_hd<="0000000000001111";
chnl_active_sd<="00100";
elsif group_enable="0011" then
chnl_active_hd<="0000000011111111";
chnl_active_sd<="01000";
elsif group_enable="0111" then
chnl_active_hd<="0000111111111111";
chnl_active_sd<="01100";
else 
chnl_active_hd<="1111111111111111";
chnl_active_sd<="10000";
end if;

end process;
END a;	