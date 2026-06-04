LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY SM1 IS 
PORT(
	CLK : IN std_logic;
	RST : IN std_logic;
	A : IN std_logic;
	Z : OUT std_logic_vector(1 downto 0)
);
END SM1;

ARCHITECTURE logic OF SM1 IS
	TYPE type_state IS (E0, E1, E2, E3);
	SIGNAL atual_state : type_state;
	SIGNAL reg_state : type_state;
	
	BEGIN
	PROCESS (CLK, reg_state)
	BEGIN
		IF (CLK'event AND CLK='0') THEN
			atual_state <= reg_state;
		END IF;
	END PROCESS;
	
	PROCESS (atual_state, RST, A)
	BEGIN
		IF (RST = '1') THEN
			reg_state <= E0;
			Z <= "00";
		ELSE
			CASE atual_state IS
				WHEN E0 => 
					IF (A = '0') THEN
						reg_state <= E0;
					ELSIF (A = '1') THEN
						reg_state <= E1;
					END IF;
					z <= "00";
				WHEN E1 => 
					IF (A = '0') THEN
						reg_state <= E1;
					ELSIF (A = '1') THEN
						reg_state <= E2;
					END IF;
					z <= "01";
				WHEN E2 => 
					IF (A = '0') THEN
						reg_state <= E2;
					ELSIF (A = '1') THEN
						reg_state <= E3;
					END IF;
					z <= "10";
				WHEN E3 => 
					IF (A = '0') THEN
						reg_state <= E3;
					ELSIF (A = '1') THEN
						reg_state <= E0;
					END IF;
					z <= "11";
				WHEN OTHERS =>
					Z <= "XX";
				END CASE;
			END IF;					
	END PROCESS;
END logic;