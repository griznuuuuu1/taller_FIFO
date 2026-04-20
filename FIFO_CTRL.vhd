LIBRARY IEEE               ;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD   .ALL; 
----------------------------------------------
ENTITY FIFO_CTRL IS
	GENERIC
	(
		ADDR_WIDTH : NATURAL := 4
	);
	PORT
	(
		CLK         : IN  STD_LOGIC                                ;
		RESET       : IN  STD_LOGIC                                ;
		RD          : IN  STD_LOGIC                                ;
		WR          : IN  STD_LOGIC                                ;
		EMPTY       : OUT STD_LOGIC                                ;
		FULL        : OUT STD_LOGIC                                ;
		W_ADDR      : OUT STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
		R_ADDR      : OUT STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
		R_ADDR_NEXT : OUT STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0)
	);
END ENTITY FIFO_CTRL;
----------------------------------------------
ARCHITECTURE arch OF FIFO_CTRL IS
SIGNAL W_PTR_REG, W_PTR_NEXT, W_PTR_SUCC : STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
SIGNAL R_PTR_REG, R_PTR_NEXT, R_PTR_SUCC : STD_LOGIC_VECTOR(ADDR_WIDTH - 1 DOWNTO 0);
SIGNAL FULL_REG , FULL_NEXT              : STD_LOGIC                                ;
SIGNAL EMPTY_REG, EMPTY_NEXT             : STD_LOGIC                                ;
SIGNAL WR_OP                             : STD_LOGIC_VECTOR(1 DOWNTO 0)             ;
SIGNAL WR_EN                             : STD_LOGIC                                ;
BEGIN
	
	PROCESS(CLK, RESET)
	BEGIN
		IF(RESET = '1') THEN
			W_PTR_REG <= (OTHERS => '0');
			R_PTR_REG <= (OTHERS => '0');
			FULL_REG  <= '0'            ;
			EMPTY_REG <= '1'            ;
		ELSIF(RISING_EDGE(CLK)) THEN
			W_PTR_REG <= W_PTR_NEXT;
			R_PTR_REG <= R_PTR_NEXT;
			FULL_REG  <= FULL_NEXT ;
			EMPTY_REG <= EMPTY_NEXT;
		END IF;
	END PROCESS;
	
	W_PTR_SUCC <= STD_LOGIC_VECTOR(UNSIGNED(W_PTR_REG) + 1);
	R_PTR_SUCC <= STD_LOGIC_VECTOR(UNSIGNED(R_PTR_REG) + 1);
	
	-----------------------------------------------------------------------------------------------------------
	WR_OP <= WR & RD;
	
	PROCESS(W_PTR_REG, W_PTR_SUCC, R_PTR_REG, R_PTR_SUCC, WR_OP, EMPTY_REG, FULL_REG)
	BEGIN
		W_PTR_NEXT <= W_PTR_REG;
		R_PTR_NEXT <= R_PTR_REG;
		EMPTY_NEXT <= EMPTY_REG;
		FULL_NEXT  <= FULL_REG ;
		CASE WR_OP IS
				--////////////////////////////////////
			WHEN "00"   =>          --SIN OPERACION
				--////////////////////////////////////
				NULL;                    --las siguientes posiciones seran las mismas
				                         --que en la posicion actual
				--////////////////////////////////////
			WHEN "01"   =>          --LEER
				--////////////////////////////////////
				IF(EMPTY_REG /= '1') THEN        --Si el registro no esta vacio
					R_PTR_NEXT <= R_PTR_SUCC;    --asigna la siguiente posicion y
					FULL_NEXT <= '0'        ;    --quita el estado de lleno.
					
					IF(R_PTR_SUCC = W_PTR_REG) THEN --Si la posicion de lectura siguiente es 
						EMPTY_NEXT <= '1';          --igual a la de escritura, asigna
						                            --el estado vacio.
						                            --Si no es igual, mantiene el
						                            --estado anterior.
					END IF;
				END IF;
				--////////////////////////////////////
			WHEN "10"   =>          --ESCRIBIR
				--////////////////////////////////////
				IF(FULL_REG /= '1') THEN         --Si el registro no esta lleno
					W_PTR_NEXT <= W_PTR_SUCC;    --asigna la siguiente posicion y
					EMPTY_NEXT <= '0'       ;    --quita el estado de vacio.
					
					IF(W_PTR_SUCC = R_PTR_REG) THEN --Si la posicion de escritura siguiente es
						FULL_NEXT <= '1';           --igual a la posicion de lectura,
						                            --asigna el estado de lleno.
					END IF;                         --Si no es igual, mantiene el                            
				END IF;                             --estado anterior.
				--////////////////////////////////////
			WHEN OTHERS =>          --LEER Y ESCRIBIR AL TIEMPO
				--////////////////////////////////////
					W_PTR_NEXT <= W_PTR_SUCC;
					R_PTR_NEXT <= R_PTR_SUCC;
				--////////////////////////////////////
		END CASE;
	END PROCESS;
	
	--SALIDAS
	W_ADDR      <= W_PTR_REG;
	R_ADDR      <= W_PTR_REG;
	FULL        <= FULL_REG ;
	EMPTY       <= EMPTY_REG;
	R_ADDR_NEXT <= R_PTR_NEXT;
	
END ARCHITECTURE arch;
