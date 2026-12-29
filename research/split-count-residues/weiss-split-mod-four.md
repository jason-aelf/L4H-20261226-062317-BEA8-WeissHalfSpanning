# Two more residue classes for complete split graphs

For \(G=K_s\vee I_m\), write \(N\) for the connected spanning subgraph count, \(f=v_2(s!)\), and \(m_E=\binom{s}{2}+sm\). The earlier partition argument gives \(v_2(N)=f\) when \(m\ge f+1\) and \(s\equiv1,2,3,4\pmod6\). Keeping one more bit gives
\[
v_2(N)=f+1 \quad (m\ge f+2)
\]
in the following further cases:
\[
s\equiv5\pmod{12}\text{ and }m\text{ even},
\qquad
s\equiv6\pmod{12}\text{ and }m\text{ odd}.
\]
In both cases the graph is not half-connected. In fact the exclusion holds for every \(m\) of the indicated parity, using an elementary density bound for \(m\le f+1\). [Earlier partition argument](https://github.com/lean4human/L4H-20261226-062317-BEA8-WeissHalfSpanning/issues/2#issuecomment-8200404993)

The terms with an even number \(k\) of partition blocks vanish modulo \(2^{f+2}\) when \(m\ge f+2\), because their bases are even. For odd \(k\), the grouped coefficient of each term is divisible by \(2^f\). A block size \(a\ge3\) contributes at least two additional powers of two, since
\[
\binom{a}{2}-v_2(a!)\ge2.
\]
For \(a=3\) this is equality. For \(a\ge4\) it follows from \(v_2(a!)\le a-1\). Thus only singletons and doubletons remain after dividing by \(2^f\) and reducing modulo four.

Let \(M=s!/2^f\), and let \(b\) be the number of doubletons, \(k=s-b\) the odd number of blocks. The sign of the term is positive, and the normalized coefficient is \(M\binom{k}{b}/k\), with the odd denominator interpreted modulo four. The base of the term is \(s+b=2s-k\). For even \(m\), this odd base to the \(m\)-th power is one modulo four, and \(k^{-1}\equiv k\pmod4\). For odd \(m\), we have \(k^{-1}(2s-k)\equiv 2s-1\pmod4\), because \(k^{-1}\) is odd. Therefore \(N/2^f\) is congruent modulo four to \(M\) times \(T_s(1)+3T_s(3)\) when \(m\) is even and to \(M\) times \((2s-1)(T_s(1)+T_s(3))\) when \(m\) is odd. Here \(T_s(j)\) counts tilings of length \(s\) having \(j\bmod 4\) unit or domino tiles in total. The factor \(M\) is odd, so it does not change whether a residue equals two modulo four.

Appending a final tile gives \(T_s(j)=T_{s-1}(j-1)+T_{s-2}(j-1)\), with indices \(j\) taken modulo four. The initial profiles are \(T_0=(1,0,0,0)\) and \(T_1=(0,1,0,0)\). Modulo four the pair of profiles at indices 24 and 25 equals the initial pair, so the residues repeat with period 24. A finite evaluation on indices \(0\) through \(23\) gives two for the even-\(m\) expression precisely at \(s\equiv5\pmod{12}\), and gives two for the odd-\(m\) expression precisely at \(s\equiv6\pmod{12}\). The Lean code checks the recurrence period and both finite residue comparisons. [Lean residue certificate](WeissTilingModFour.lean)

As \(s\ge5\) and \(m\ge f+2\) in these new cases, \(m_E-1>f+1\), excluding \(N=2^{m_E-1}\). If \(m\le f+1\le s\), the preceding lower bound on the clique reliability remains \(R(K_s)\ge (91/128)(15/16)\). The independent-vertex factor is at least \(1-s2^{-s}\ge27/32\), since \(s2^{-s}\) decreases for \(s\ge5\). Thus the reliability is at least \((91/128)(15/16)(27/32)>1/2\). The valuation and finite-profile computations leave the other residue and parity classes open.

The complete normalized table \((N/2^f)M^{-1}\bmod4\) is indexed by \(s\bmod12\) and recorded in `WeissTilingModFour.residueTable`. The theorem `WeissTilingModFour.residues_table` checks it for every natural \(s\). For \(m\ge f+3\) it also follows by reducing the [mod-eight table](weiss-split-mod-eight.md).
