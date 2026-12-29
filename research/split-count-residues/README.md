# Normalized connected spanning subgraph counts for complete split graphs

The [modulo-four](weiss-split-mod-four.md) and [modulo-eight](weiss-split-mod-eight.md) results give periodic residue formulas after removing the powers of two in the clique factorial. Both notes include the partition-to-tiling derivation.

Use Python 3.10 or later with assertions enabled to compare the tables with exact grouped partition counts.

```sh
python3 research/split-count-residues/check_weiss_split_residues.py
```

The accompanying Lean files check the recurrence and complete residue tables for every index. They were checked using Lean 4.35.0, Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`, trust level zero, warnings as errors, and `leanchecker`.

Original notes and verification code are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
