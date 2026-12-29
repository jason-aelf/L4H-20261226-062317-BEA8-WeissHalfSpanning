"""Check the mod-four and mod-eight tables against exact partition counts."""

from math import factorial

from check_weiss_split import connected_count, valuation


MOD_FOUR = (
    (0, 0), (1, 1), (1, 3), (3, 1), (1, 1), (2, 0),
    (0, 2), (1, 3), (3, 3), (1, 3), (3, 3), (0, 0),
)
MOD_EIGHT = (
    (0, 0), (1, 1), (1, 3), (7, 5), (1, 5), (2, 4),
    (4, 2), (1, 3), (3, 7), (1, 3), (3, 7), (0, 4),
    (0, 4), (1, 5), (5, 3), (3, 1), (5, 1), (6, 4),
    (4, 6), (1, 7), (7, 7), (5, 7), (7, 3), (4, 4),
)


def check_table(table, digits):
    modulus = 1 << digits
    checked = 0
    for s in range(1, 34):
        factorial_s = factorial(s)
        f = valuation(factorial_s)
        odd_inverse = pow(factorial_s >> f, -1, modulus)
        for m in range(f + digits, f + digits + 5):
            normalized, remainder = divmod(connected_count(s, m), 1 << f)
            assert remainder == 0
            assert normalized * odd_inverse % modulus == table[s % len(table)][m % 2], (s, m)
            checked += 1
    print(f"Verified all {checked} sampled normalized residues modulo {modulus}.")


if __name__ == "__main__":
    check_table(MOD_FOUR, 2)
    check_table(MOD_EIGHT, 3)
