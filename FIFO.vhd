LIBRARY IEEE               ;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD   .ALL;
----------------------------------------------
ENTITY FIFO IS
	GENERIC
	(
		ADDR_WIDTH : INTEGER := 2;
		DATA_WIDTH : INTEGER := 8
	);
	PORT
	(
		CLK    : IN  STD_LOGIC                                ;
		RESET  : IN  STD_LOGIC                                ;
		RD     : IN  STD_LOGIC                                ;
		WR     : IN  STD_LOGIC                                ;
		W_DATA : IN  STD_LOGIC_VECTOR(DATA_WIDTH - 1 DOWNTO 0);
		EMPTY  : OUT STD_LOGIC                                ;
		FULL   : OUT STD_LOGIC                                ;
		R_DATA : OUT STD_LOGIC_VECTOR(DATA_WIDTH - 1 DOWNTO 0)
	);
END ENTITY FIFO;
----------------------------------------------
ARCHITECTURE structural OF FIFO IS
SIGNAL FULL_S   : STD_LOGIC;
SIGNAL FULL_TMP : STD_LOGIC;
SIGNAL WR_ENA_S  : STD_LOGIC;
SIGNAL W_ADDR_S : STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
SIGNAL R_ADDR_S : STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
BEGIN
	--la habilitacion de escritura solo es cuando la FIFO no esta llena
	WR_ENA_S <= WR AND (NOT FULL_TMP);
	FULL_TMP <= FULL_S               ;
	FULL     <= FULL_S               ;
	
	CTRL_UNIT : ENTITY WORK.FIFO_CTRL
	GENERIC MAP
	(
		ADDR_WIDTH => ADDR_WIDTH
	)
	PORT MAP
	(
		CLK    => CLK     ,
		RESET  => RESET   ,
		RD     => RD      ,
		WR     => WR      ,
		EMPTY  => EMPTY   ,
		FULL   => FULL_S  ,
		W_ADDR => W_ADDR_S,
		R_ADDR => R_ADDR_S
	);
	
	REG_FILE_UNIT : ENTITY WORK.register_file
	GENERIC MAP
	(
		ADDR_WIDTH => ADDR_WIDTH,
		DATA_WIDTH => DATA_WIDTH
	)
	PORT MAP
	(
		CLK    => CLK     ,
		W_ADDR => W_ADDR_S,
		R_ADDR => R_ADDR_S,
		W_DATA => W_DATA  ,
		R_DATA => R_DATA  ,
		WR_ENA => WR_ENA_S
	);
END ARCHITECTURE structural;
