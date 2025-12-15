library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_day3_bank_max is
end entity;

architecture sim of tb_day3_bank_max is

    constant MAX_LEN : integer := 15;

    signal clk       : std_logic := '0';
    signal reset_n   : std_logic := '0';
    signal start     : std_logic := '0';
    signal len       : integer range 0 to 15 := 0;
    signal digits_in : unsigned(59 downto 0) := (others => '0');
    signal done      : std_logic;
    signal max_val   : unsigned(6 downto 0);

    type string_array is array(0 to 3) of string(1 to 15);

    constant banks : string_array :=
        ("987654321111111",
         "811111111111119",
         "234234234234278",
         "818181911112111");

    function pack_digits(s: string) return unsigned is
        variable res : unsigned(59 downto 0) := (others => '0');
        variable v   : unsigned(3 downto 0);
        variable hi  : integer;
        variable lo  : integer;
        variable d   : integer;
    begin
        for k in 0 to s'length-1 loop
            d  := character'pos(s(s'low + k)) - character'pos('0');
            v  := to_unsigned(d, 4);
            hi := res'high - k*4;
            lo := hi - 3;
            res(hi downto lo) := v;
        end loop;
        return res;
    end function;

begin

    clk <= not clk after 5 ns;

    dut: entity work.day3_bank_max
        port map(
            clk       => clk,
            reset_n   => reset_n,
            start     => start,
            len       => len,
            digits_in => digits_in,
            done      => done,
            max_val   => max_val
        );

    process
        variable total : integer := 0;
        variable mv    : integer;
    begin
        reset_n <= '0';
        wait for 30 ns;
        reset_n <= '1';
        wait for 20 ns;

        for i in 0 to 3 loop
            len       <= MAX_LEN;
            digits_in <= pack_digits(banks(i));
            start     <= '1';
            wait until rising_edge(clk);
            start <= '0';
            wait until done = '1';
            mv := to_integer(max_val);
            total := total + mv;
            wait for 20 ns;
        end loop;

        report "Total output joltage = " & integer'image(total);

        wait;
    end process;

end architecture;
