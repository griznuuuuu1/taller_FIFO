LIBRARY IEEE               ;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD   .ALL;
---------------------------------------------------
ENTITY register_file IS
	GENERIC
	(	
		DATA_WIDTH : INTEGER := 8;
		ADDR_WIDTH : INTEGER := 2
	);
	PORT
	(
		CLK    : IN  STD_LOGIC                                ;
		WR_ENA : IN  STD_LOGIC                                ;
		W_ADDR : IN  STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
		R_ADDR : IN  STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
		W_DATA : IN  STD_LOGIC_VECTOR(DATA_WIDTH - 1 DOWNTO 0);
		R_DATA : OUT STD_LOGIC_VECTOR(DATA_WIDTH - 1 DOWNTO 0)
	);
END register_file;
---------------------------------------------------
ARCHITECTURE RTL OF register_file IS
	TYPE   MEM_2D_TYPE IS ARRAY (0 TO 2 **ADDR_WIDTH - 1) OF STD_LOGIC_VECTOR(DATA_WIDTH - 1 DOWNTO 0);
	SIGNAL ARRAY_REG : MEM_2D_TYPE                                                                    ;
	SIGNAL EN        : STD_LOGIC_VECTOR(2**ADDR_WIDTH - 1 DOWNTO 0)                                   ;
	SIGNAL ADDR_REG  : STD_LOGIC_VECTOR(   ADDR_WIDTH - 1 DOWNTO 0)                                   ;
BEGIN
	--WRITE PROCESS
	PROCESS(CLK)
	BEGIN
		IF(RISING_EDGE(CLK)) THEN
			IF(WR_ENA = '1') THEN
				ARRAY_REG(TO_INTEGER(UNSIGNED(W_ADDR))) <= W_DATA;
			END IF;
			ADDR_REG <= R_ADDR;
		END IF;
	END PROCESS;
	
	--READ PORT
	R_DATA <= ARRAY_REG(TO_INTEGER(UNSIGNED(R_ADDR)));
END ARCHITECTURE RTL;