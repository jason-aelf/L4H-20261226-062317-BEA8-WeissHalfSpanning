# A binary valuation for joins with a bipartite core

Let \(H\) be a finite simple graph on \(s\) vertices with at least two edges. Let \(I_m\) be an independent set of \(m\ge2\) new vertices, and let \(G=H\vee I_m\). Write \(N\) for the number of connected spanning subgraphs of \(G\). Let \(b_3(H)\) count unordered partitions of the vertices of \(H\) into exactly three nonempty independent sets. Then
\[
N\equiv 2b_3(H)\pmod4.
\]
Consequently, if \(H\) is connected and bipartite with a bridge and at least three vertices, then \(v_2(N)=1\). Such a join cannot have exactly half of its spanning subgraphs connected.

## Partition inversion

Every independent vertex must meet the core by a retained edge. For a partition \(\pi\) of the core into \(k\) blocks, count the subgraphs with all independent vertices incident and with connectivity partition on the core refining \(\pi\). Allow any edge of \(H\) within a block, and let each independent vertex take a nonempty neighbor set in exactly one block. The number of choices is
\[
2^{e_H(\pi)}U(\pi)^m,\qquad U(\pi)=\sum_{D\in\pi}(2^{|D|}-1),
\]
where \(e_H(\pi)\) counts edges of \(H\) with both ends in the same block. Inversion on the partition lattice with top Möbius coefficient \((-1)^{k-1}(k-1)!\) gives \(N\) by summing this expression with that coefficient. [Earlier partition argument for complete split graphs](https://github.com/lean4human/L4H-20261226-062317-BEA8-WeissHalfSpanning/issues/2#issuecomment-8200404993)

For even \(k\), the base \(U(\pi)\) is even, and \(m\ge2\) makes the term zero modulo four. For \(k=1\), at least two core edges supply a factor of four. For \(k\ge5\), the factorial supplies a factor of four. At \(k=3\), the coefficient is \(2\), the base is odd, and an internal edge supplies another factor of two. Exactly the three-block independent partitions contribute, each contributing two modulo four.

## A connected bipartite core with a bridge

Let \(P_H(3)\) be the number of proper colorings with three available labeled colors. A connected bipartite graph containing an edge has exactly six such colorings using exactly two colors. Each independent partition into three nonempty blocks gives six colorings using all three. Hence \(b_3(H)=P_H(3)/6-1\).

Delete the bridge and let \(H_1,H_2\) be the components rooted at the bridge endpoints. Among the \(P_{H_i}(3)\) colorings the root has each of the three colors equally often. Exactly two thirds of the combined colorings give different endpoint colors, so
\[
P_H(3)=\frac23 P_{H_1}(3)P_{H_2}(3).
\]
Each \(P_{H_i}(3)\) is divisible by three by root-color symmetry. Since the original graph has at least three vertices, one component has an edge. Its proper colorings use at least two colors and permuting the three colors acts freely, so that factor is divisible by six. Thus \(P_H(3)\) is divisible by twelve and \(b_3(H)\) is odd.

The join has at least eight edges under these hypotheses. The half count has valuation at least seven, while the connected count has valuation one.

## Exact replay

Run the included Python checker from this directory with assertions enabled. It compares exact partition counts with direct spanning-subgraph enumeration on small joins and verifies the mod-four identity and bridge cases. The original note and code are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

[WeissJoinModFour.lean](WeissJoinModFour.lean) verifies the parity of the neighbor-choice base and the complete per-partition reduction in `WeissJoinModFour.partition_term_eq`. It takes the block sizes and internal edge count as inputs. The graph-theoretic partition inversion is proved above. The file passed Lean 4.35.0 with trust level zero, warnings as errors and `leanchecker`.
