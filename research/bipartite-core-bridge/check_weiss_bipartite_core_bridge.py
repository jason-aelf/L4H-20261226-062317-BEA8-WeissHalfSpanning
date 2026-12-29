"""Replay the binary residue for joins with a bipartite core."""

from itertools import combinations
from math import factorial


def partitions(vertices):
    if not vertices:
        yield ()
        return
    vertex, *tail = vertices
    for blocks in partitions(tail):
        yield ((vertex,), *blocks)
        for i, block in enumerate(blocks):
            yield (*blocks[:i], (vertex, *block), *blocks[i + 1:])


def counts(size, edges, m):
    connected = 0
    independent_partitions = 0
    for blocks in partitions(list(range(size))):
        k = len(blocks)
        internal = sum(edge in edges for block in blocks for edge in combinations(sorted(block), 2))
        if k == 3 and internal == 0:
            independent_partitions += 1
        choices = sum((1 << len(block)) - 1 for block in blocks)
        connected += (-1) ** (k - 1) * factorial(k - 1) * (1 << internal) * choices ** m
    return connected, independent_partitions


def proper_three_colorings(size, edges):
    colors = [0] * size

    def color(vertex):
        if vertex == size:
            return 1
        unavailable = {colors[u] for u in range(vertex) if (u, vertex) in edges}
        count = 0
        for c in range(3):
            if c not in unavailable:
                colors[vertex] = c
                count += color(vertex + 1)
        return count

    return color(0)


def is_connected(size, edges):
    reached = {0}
    for _ in range(size - 1):
        for u, v in edges:
            if u in reached or v in reached:
                reached.update((u, v))
    return len(reached) == size


def is_bipartite(size, edges):
    return any(all(((mask >> u) ^ (mask >> v)) & 1 for u, v in edges)
               for mask in range(1 << size))


def direct_count(size, core, m):
    edges = [*core, *((u, v) for u in range(size) for v in range(size, size + m))]
    return sum(is_connected(size + m, chosen)
               for k in range(len(edges) + 1) for chosen in combinations(edges, k))


if __name__ == "__main__":
    samples = bridges = direct = 0
    for size in range(3, 6):
        candidates = list(combinations(range(size), 2))
        for k in range(2, len(candidates) + 1):
            for chosen in combinations(candidates, k):
                core = set(chosen)
                connected, b3 = counts(size, core, 2)
                assert connected % 4 == 2 * b3 % 4
                samples += 1
                if size <= 4:
                    assert connected == direct_count(size, core, 2)
                    direct += 1
                if (is_connected(size, core) and is_bipartite(size, core)
                        and any(not is_connected(size, core - {edge}) for edge in core)):
                    assert proper_three_colorings(size, core) % 12 == 0
                    assert connected % 4 == 2
                    bridges += 1
    print(f"Modulo four checked on {samples} labelled cores and {bridges} bridge cases.")
    print(f"Full inversion checked against direct enumeration on {direct} joins.")
