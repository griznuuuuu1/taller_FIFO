LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD   .ALL;
---------------------------------------------------
ENTITY TB_FIFO IS
END ENTITY TB_FIFO;
---------------------------------------------------
ARCHITECTURE testbench OF TB_FIFO IS
SIGNAL TB_CLK    : STD_LOGIC                    := '1'       ;
SIGNAL TB_RESET  : STD_LOGIC                    := '1'       ;
SIGNAL TB_RD     : STD_LOGIC                    := '0'       ;
SIGNAL TB_WR     : STD_LOGIC                    := '0'       ;
SIGNAL TB_W_DATA : STD_LOGIC_VECTOR(7 DOWNTO 0) := "10000000";
SIGNAL TB_EMPTY  : STD_LOGIC                                 ;
SIGNAL TB_FULL   : STD_LOGIC                                 ;
SIGNAL TB_R_DATA : STD_LOGIC_VECTOR(7 DOWNTO 0)              ;
BEGIN
	
	DUT : ENTITY WORK.FIFO
	GENERIC MAP
	(
		ADDR_WIDTH => 2,
		DATA_WIDTH => 8
	)
	PORT MAP
	(
		CLK    => TB_CLK   ,
		RESET  => TB_RESET ,
		RD     => TB_RD    ,
		WR     => TB_WR    ,
		W_DATA => TB_W_DATA,
		EMPTY  => TB_EMPTY ,
		FULL   => TB_FULL  ,
		R_DATA => TB_R_DATA
	);
	
	TB_CLK     <= (NOT TB_CLK) AFTER   5 ns;
	TB_RESET   <= '0'          AFTER  10 ns;
	TB_WR      <= '1'          AFTER  10 ns,
				  '0'          AFTER  70 ns;
	
	TB_RD      <= '1'          AFTER  50 ns,
				  '0'          AFTER 120 ns;
	
	TB_W_DATA <= "01000000"    AFTER  30 ns,
				 "00100000"    AFTER  40 ns,
				 "00010000"    AFTER  50 ns;
	
	
END ARCHITECTURE testbench;

