import Mathlib

namespace WeissTilingModFour

abbrev Profile := Fin 4 → ZMod 4

def initial : Profile := fun i => if i = 0 then 1 else 0

def next (a b : Profile) : Profile := fun i => a (i - 1) + b (i - 1)

def step (s : Profile × Profile) : Profile × Profile :=
  (s.2, next s.2 s.1)

def start : Profile × Profile := (initial, next initial (fun _ => 0))

def state (n : ℕ) : Profile × Profile := (step^[n]) start

def residues (s : ℕ) : ZMod 4 × ZMod 4 :=
  let a := (state s).1
  (a 1 + 3 * a 3, (2 * (s : ZMod 4) - 1) * (a 1 + a 3))

theorem state_period : ∀ n : ℕ, state (n+24) = state n := by
  have hstart : state 24 = start := by decide
  intro n
  unfold state
  rw [Function.iterate_add_apply]
  rw [show (step^[24]) start = start from hstart]

theorem extra_valuation_classes (s : Fin 24) :
    ((residues s).1 = 2 ↔ (s : ℕ) % 12 = 5) ∧
    ((residues s).2 = 2 ↔ (s : ℕ) % 12 = 6) := by
  revert s
  decide

/-- Normalized residues before multiplication by the odd part of `s!`. -/
def residueTable : Fin 12 → ZMod 4 × ZMod 4 :=
  ![(0, 0), (1, 1), (1, 3), (3, 1), (1, 1), (2, 0),
    (0, 2), (1, 3), (3, 3), (1, 3), (3, 3), (0, 0)]

theorem residues_period : Function.Periodic residues 24 := by
  intro s
  unfold residues
  rw [state_period]
  push_cast
  have hz : (24 : ZMod 4) = 0 := by decide
  rw [hz, add_zero]

theorem residues_table (s : ℕ) :
    residues s = residueTable ⟨s % 12, Nat.mod_lt _ (by decide)⟩ := by
  have hfinite : ∀ t : Fin 24,
      residues t = residueTable ⟨(t : ℕ) % 12, Nat.mod_lt _ (by decide)⟩ := by decide
  rw [← residues_period.map_mod_nat s]
  convert hfinite ⟨s % 24, Nat.mod_lt _ (by decide)⟩ using 2
  apply Fin.ext
  exact (Nat.mod_mod_of_dvd s (by decide : 12 ∣ 24)).symm

end WeissTilingModFour

#print axioms WeissTilingModFour.state_period
#print axioms WeissTilingModFour.extra_valuation_classes
#print axioms WeissTilingModFour.residues_table
