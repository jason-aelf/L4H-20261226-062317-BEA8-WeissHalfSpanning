# Half connectivity for joins of trees and independent sets

For a finite tree \(T\) on at least one vertex and \(m\ge1\), the join \(T\vee I_m\) has half of its spanning subgraphs connected exactly in the two cases that give \(K_2\) or \(K_3\). If \(T\) has at least three vertices and \(m\ge2\), the [bipartite core congruence](https://github.com/lean4human/L4H-20261226-062317-BEA8-WeissHalfSpanning/issues/2#issuecomment-8202302160) gives valuation one for the connected count. We handle \(m=1\) by a local reliability identity and then check the two small cores.

## Adding a vertex at an existing edge

Write \(R(G)\) for the probability that an independent retention of the edges of \(G\), each with probability \(1/2\), is connected. Suppose \(uv=e\) is an edge of \(G\), and obtain \(G^+\) by adjoining a new vertex with neighbors \(u,v\) only. Then
\[
R(G^+)=R(G)-\tfrac14 R(G-e).
\]
To verify this, let \(H=G-e\), let \(c=R(H)\), and let \(b\) be the probability that the retained graph on \(H\) has exactly two components separating \(u,v\). Then \(R(G)=c+b/2\). If the retained graph on \(H\) is connected, connectivity in \(G^+\) requires at least one of the two new edges, with probability \(3/4\). If it has the two separating components, then either both new edges survive or exactly one survives along with \(e\). These disjoint events have total probability \(1/4+(1/2)(1/2)=1/2\). In every other case the three edges on \(u,v\) and the new vertex cannot connect the retained graph. Thus \(R(G^+)=3c/4+b/2\), giving the identity. This calculation specializes [Ming-Chih Kao’s two-terminal substitution formula](https://github.com/koolkao/half-connected-graphs/blob/b3377d297f48378a8538cb7d327803c33ad64bb6/NOTE.md).

Starting at \(K_2\), one such attachment gives \(K_3\), with reliability \(1/2\). After that step every base edge belongs to a triangle, so its deletion leaves the graph connected and has positive reliability. Every further attachment strictly decreases reliability. This proves that the only half-connected graphs built by starting with \(K_2\) and adjoining vertices with adjacent neighbors in this way are \(K_2,K_3\). The cone over a tree has this construction by rooting the tree and adjoining its vertices in parent-before-child order, with the new vertex attached along the edge from its parent to the cone vertex.

## Core orders one and two

For a one-vertex core the join is a star and is connected only if every edge survives. Its reliability is \(2^{-m}\), equal to \(1/2\) for \(m=1\).

For a two-vertex core, every independent vertex has two incident edges and is nonisolated with probability \(3/4\). If the core edge survives, nonisolation at all independent vertices suffices. If it fails, at least one independent vertex must have both incident edges survive. The reliability is therefore
\[
(3/4)^m-\tfrac12(1/2)^m.
\]
It equals \(1/2\) for \(m=1\), is \(7/16\) for \(m=2\), and is bounded by \((3/4)^3<1/2\) for all \(m\ge3\).

The original note is available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
