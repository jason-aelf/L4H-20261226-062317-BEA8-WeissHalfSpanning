from collections import Counter
from functools import cache
from itertools import combinations
from math import comb, factorial, prod


def partitions(total, minimum=1):
    if total == 0:
        yield ()
    for size in range(minimum, total+1):
        for tail in partitions(total-size, size):
            yield (size,) + tail


@cache
def coefficients(clique):
    result = Counter()
    for blocks in partitions(clique):
        k = len(blocks)
        size_factor = prod(factorial(a) for a in blocks)
        multiplicity_factor = prod(factorial(n) for n in Counter(blocks).values())
        partition_count, remainder = divmod(factorial(clique), size_factor*multiplicity_factor)
        assert remainder == 0
        base = sum((1 << a)-1 for a in blocks)
        exponent = sum(comb(a, 2) for a in blocks)
        result[base] += (-1)**(k-1)*factorial(k-1)*partition_count*(1 << exponent)
    return result


def connected_count(clique, independent):
    return sum(coefficient*base**independent for base, coefficient in coefficients(clique).items())


def direct_count(clique, independent):
    n = clique + independent
    edges = [edge for edge in combinations(range(n), 2) if edge[0] < clique]
    count = 0
    for mask in range(1 << len(edges)):
        reached = {0}
        while True:
            old_size = len(reached)
            for index, (u, v) in enumerate(edges):
                if mask >> index & 1 and (u in reached or v in reached):
                    reached.add(u)
                    reached.add(v)
            if len(reached) == old_size:
                break
        count += len(reached) == n
    return count


def valuation(n):
    assert n > 0
    return (n & -n).bit_length()-1


if __name__ == "__main__":
    for s in range(1, 5):
        for m in range(4):
            assert connected_count(s, m) == direct_count(s, m)
    assert connected_count(5, 0) == direct_count(5, 0) == 728
    cases = [(s, m) for s in range(2, 5) for m in range(1, valuation(factorial(s))+1)]
    for s, m in cases:
        print((s, m), connected_count(s, m), 1 << (comb(s, 2)+s*m-1))
    residues = (0, 1, 1, 1, 1, 0)
    for s in range(501):
        parity = sum(comb(s-b, b) for b in range(s//2+1) if (s-b)%2)%2
        assert parity == residues[s % 6]
    checked = 0
    for s in range(1, 41):
        f = valuation(factorial(s))
        for m in range(f+1, f+7):
            count = connected_count(s, m)
            assert count % (1 << f) == 0
            assert (count >> f) % 2 == residues[s % 6]
            checked += 1
    print(f"Checked the valuation predicate for {checked} pairs and tiling parity through s=500.")
