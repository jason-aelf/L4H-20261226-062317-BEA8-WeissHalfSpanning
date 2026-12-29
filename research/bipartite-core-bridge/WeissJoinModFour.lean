import Mathlib

namespace WeissJoinModFour

def term (blocks internalEdges base externalSize : ℕ) : ZMod 4 :=
  (-1) ^ (blocks - 1) * ((blocks - 1).factorial : ZMod 4) *
    2 ^ internalEdges * (base : ZMod 4) ^ externalSize

private theorem even_base_power {base m : ℕ} (hbase : 2 ∣ base) (hm : 2 ≤ m) :
    (base : ZMod 4) ^ m = 0 := by
  obtain ⟨b, rfl⟩ := hbase
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
  push_cast
  rw [pow_add, mul_pow]
  simp [show (2 : ZMod 4) ^ 2 = 0 by decide]

private theorem odd_base_times_two {base m : ℕ} (hbase : base % 2 = 1) :
    2 * (base : ZMod 4) ^ m = 2 := by
  have hb : base = 2 * (base / 2) + 1 := by omega
  have hstep : 2 * (base : ZMod 4) = 2 := by
    conv_lhs => rw [hb]
    push_cast
    ring_nf
    simp [show (4 : ZMod 4) = 0 by decide]
  induction m with
  | zero => simp
  | succ n ih => rw [pow_succ, ← mul_assoc, ih, hstep]

theorem term_eq (blocks internalEdges base m : ℕ) (positive : 0 < blocks)
    (hm : 2 ≤ m) (hbase : base % 2 = blocks % 2)
    (one_block : blocks = 1 → 2 ≤ internalEdges) :
    term blocks internalEdges base m = if blocks = 3 ∧ internalEdges = 0 then 2 else 0 := by
  by_cases hEven : blocks % 2 = 0
  · have hb : 2 ∣ base := Nat.dvd_of_mod_eq_zero (hbase.trans hEven)
    have hk : blocks ≠ 3 := by omega
    simp [term, even_base_power hb hm, hk]
  by_cases hOne : blocks = 1
  · subst blocks
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le (one_block rfl)
    simp [term, hd, pow_add, show (2 : ZMod 4) ^ 2 = 0 by decide]
  by_cases hThree : blocks = 3
  · subst blocks
    cases internalEdges with
    | zero =>
        simpa [term] using odd_base_times_two (m := m) hbase
    | succ n =>
        simp only [term, show (3 : ℕ) - 1 = 2 by decide, show (2 : ℕ).factorial = 2 by decide]
        push_cast
        norm_num
        ring_nf
        simp [show (4 : ZMod 4) = 0 by decide]
  have hb : 4 ≤ blocks - 1 := by omega
  have hd : 4 ∣ (blocks - 1).factorial :=
    dvd_trans (by decide : 4 ∣ Nat.factorial 4) (Nat.factorial_dvd_factorial hb)
  obtain ⟨n, hn⟩ := hd
  simp [term, hn, hThree, show (4 : ZMod 4) = 0 by decide]

theorem base_parity (sizes : List ℕ) (positive : ∀ a ∈ sizes, 0 < a) :
    (sizes.map fun a => 2 ^ a - 1).sum % 2 = sizes.length % 2 := by
  induction sizes with
  | nil => rfl
  | cons a rest ih =>
    have ha := positive a (List.mem_cons_self)
    have ht : ∀ b ∈ rest, 0 < b := fun b hb => positive b (List.mem_cons_of_mem a hb)
    have hrest := ih ht
    have hhead : (2 ^ a - 1) % 2 = 1 := by
      obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero ha.ne'
      have hpow : 0 < (2 : ℕ) ^ n := by positivity
      rw [pow_succ]
      omega
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

/-- The contribution of one partition to the connected-count sum modulo four.
The graph-theoretic partition inversion supplies the block sizes and edge count. -/
theorem partition_term_eq (sizes : List ℕ) (positive : ∀ a ∈ sizes, 0 < a)
    (nonempty : 0 < sizes.length) (internalEdges m : ℕ) (hm : 2 ≤ m)
    (one_block : sizes.length = 1 → 2 ≤ internalEdges) :
    term sizes.length internalEdges (sizes.map fun a => 2 ^ a - 1).sum m =
      if sizes.length = 3 ∧ internalEdges = 0 then 2 else 0 :=
  term_eq _ _ _ _ nonempty hm (base_parity sizes positive) one_block

end WeissJoinModFour

#print axioms WeissJoinModFour.partition_term_eq
