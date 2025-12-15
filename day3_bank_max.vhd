library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity day3_bank_max is
    port(
        clk      : in  std_logic;
        reset_n  : in  std_logic;
        start    : in  std_logic;
        len      : in  integer range 0 to 15;
        digits_in: in  unsigned(59 downto 0);
        done     : out std_logic;
        max_val  : out unsigned(6 downto 0)
    );
end entity;

architecture rtl of day3_bank_max is

    constant MAX_LEN : integer := 15;

    signal running       : std_logic := '0';
    signal i_idx         : integer range 0 to MAX_LEN-1 := 0;
    signal j_idx         : integer range 0 to MAX_LEN-1 := 1;
    signal current_max   : integer range 0 to 99 := 0;

    function get_digit(vec: unsigned; idx: integer) return integer is
        variable hi : integer;
        variable lo : integer;
        variable v  : unsigned(3 downto 0);
    begin
        hi := vec'high - idx*4;
        lo := hi - 3;
        v  := vec(hi downto lo);
        return to_integer(v);
    end function;

begin

    process(clk, reset_n)
        variable di      : integer;
        variable dj      : integer;
        variable cand    : integer;
        variable last_i  : integer;
        variable last_j  : integer;
    begin
        if reset_n = '0' then
            running     <= '0';
            done        <= '0';
            i_idx       <= 0;
            j_idx       <= 1;
            current_max <= 0;
        elsif rising_edge(clk) then
            last_i := len - 2;
            last_j := len - 1;
            if start = '1' and running = '0' then
                running     <= '1';
                done        <= '0';
                i_idx       <= 0;
                j_idx       <= 1;
                current_max <= 0;
            elsif running = '1' then
                di   := get_digit(digits_in, i_idx);
                dj   := get_digit(digits_in, j_idx);
                cand := di*10 + dj;
                if cand > current_max then
                    current_max <= cand;
                end if;
                if j_idx = last_j then
                    if i_idx = last_i then
                        running <= '0';
                        done    <= '1';
                    else
                        i_idx <= i_idx + 1;
                        j_idx <= i_idx + 2;
                    end if;
                else
                    j_idx <= j_idx + 1;
                end if;
            end if;
        end if;
    end process;

    max_val <= to_unsigned(current_max, 7);

end architecture;
