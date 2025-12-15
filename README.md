The RTL module processes one bank at a time.

Inputs:

digits_in: packed array of decimal digits (each digit is 4 bits)

len: number of digits in the bank

start: start pulse

clk, reset_n

Outputs:

max_val: largest two-digit value that can be formed from the bank

done: asserted when processing of the bank is finished

The design works by scanning all valid digit pairs (i, j) where j > i.
For each pair, it forms a two-digit number:

value = digit[i] * 10 + digit[j]


The module keeps track of the maximum value found so far and updates it whenever a larger value is detected. Two counters are used to iterate over all (i, j) combinations. When all pairs are checked, done is asserted and max_val holds the final result.

The logic is fully synchronous and advances one digit pair per clock cycle.

Testbench (tb_day3_bank_max.vhd)

The testbench applies the example banks given in the puzzle description:

987654321111111

811111111111119

234234234234278

818181911112111

Each bank is packed into the input format, then the DUT is started.
After done is asserted, the returned max_val is collected and added to a running total.

At the end of the simulation, the testbench reports the final total output joltage.
For the provided example, the expected result is:

357


This confirms the correctness of the RTL implementation.
