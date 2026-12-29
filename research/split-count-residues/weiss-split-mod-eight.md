# Connected spanning subgraph counts modulo eight after normalization

Let \(N\) count the connected spanning subgraphs of the complete split graph
\(K_s\vee I_m\), with \(s,m\ge1\). Let \(f=v_2(s!)\) and \(M=s!/2^f\).
For \(m\ge f+3\), the table below gives \((N/2^f)M^{-1}\) modulo eight.
The inverse of \(M\) is taken modulo eight.

| \(s\bmod24\) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Even \(m\) | 0 | 1 | 1 | 7 | 1 | 2 | 4 | 1 | 3 | 1 | 3 | 0 |
| Odd \(m\) | 0 | 1 | 3 | 5 | 5 | 4 | 2 | 3 | 7 | 3 | 7 | 4 |

| \(s\bmod24\) | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Even \(m\) | 0 | 1 | 5 | 3 | 5 | 6 | 4 | 1 | 7 | 5 | 7 | 4 |
| Odd \(m\) | 4 | 5 | 3 | 1 | 1 | 4 | 6 | 7 | 7 | 7 | 3 | 4 |

In particular, \(v_2(N)=f+2\) for even \(m\) when \(s\equiv6,18,23\pmod{24}\)
and for odd \(m\) when \(s\equiv5,11,12,17,23\pmod{24}\).
The complete split family was already classified in the topic discussion.
[Complete split classification](https://github.com/lean4human/L4H-20261226-062317-BEA8-WeissHalfSpanning/issues/2#issuecomment-8200684087)

## Reducing the partition sum

A partition of the clique into blocks of sizes \(a_i\) contributes
\((-1)^{k-1}(k-1)!2^{\sum_i\binom{a_i}{2}}U^m\) by Möbius inversion, where
\(k\) is the block count and \(U=\sum_i(2^{a_i}-1)\). To count subgraphs
respecting the partition, allow any internal clique edges and require each
independent vertex to select a nonempty set of neighbors in one block.
The sum over partitions picks out exactly the connected subgraphs.
[Original partition calculation](https://github.com/lean4human/L4H-20261226-062317-BEA8-WeissHalfSpanning/issues/2#issuecomment-8200404993)

When \(k\) is even, so is \(U\), and \(U^m\) accounts for at least \(f+3\)
powers of two. For odd \(k\), group the partitions by the number \(n_a\)
of size-\(a\) blocks. After division by \(2^f M\), the grouped coefficient
of \(U^m\) is
\[
\frac{1}{k}\binom{k}{(n_a)_a}
\prod_a \left(\frac{2^{\binom a2}}{a!}\right)^{n_a}.
\]
Each fraction in the product has nonnegative binary valuation. Its
values for \(a=1,2,3\) are \(1,1,4/3\). For \(a\ge4\) the valuation
is at least three because \(v_2(a!)\le a-1\). Thus only block sizes
one and two, with at most one block of size three, contribute modulo eight.

With sizes one and two, \(U=2s-k\), so \(U^m\equiv1\pmod8\) for
even \(m\) and \(U^m\equiv2s-k\pmod8\) for odd \(m\). Also
\(k^{-1}\equiv k\pmod8\) for odd \(k\). With one block of size three,
the weight \((4/3)U^m/k\) is four modulo eight, since \(U\) and \(k\) are odd.

## The tiling recurrence

Let \(A_s(j)\) count ordered tilings of length \(s\) by tiles of size
one or two, where the tile count is \(j\bmod8\). Let \(D_s(j)\) count
the corresponding tilings with exactly one size-three tile. The
multinomial in the grouped sum counts these tile orders. The recurrence
obtained by appending a final tile is
\[
\begin{aligned}
 A_s(j)&=A_{s-1}(j-1)+A_{s-2}(j-1),\\
 D_s(j)&=D_{s-1}(j-1)+D_{s-2}(j-1)+A_{s-3}(j-1).
\end{aligned}
\]
All negative-length profiles are zero, \(A_0(0)=1\), and the rest of
the length-zero entries vanish. The normalized residue is the sum over
\(j\in\{1,3,5,7\}\) of \(jA_s(j)+4D_s(j)\) for even \(m\), and of
\(j(2s-j)A_s(j)+4D_s(j)\) for odd \(m\).

The state consisting of three successive \(A\) profiles, two successive
\(D\) profiles, and the phase \(s\bmod4\) agrees at indices 1 and 97.
This gives period 96 for positive lengths, and comparison of the 96
outputs with the table above proves the stated period 24 for the residues.
[Lean recurrence and residue table](WeissTilingModEight.lean)

Run `python3 check_weiss_split_residues.py` to compare the table with exact
connected spanning subgraph counts from the partition formula.
The Lean theorem checks the recurrence and its periodic table. The
partition-to-tiling derivation is the mathematical proof above.
