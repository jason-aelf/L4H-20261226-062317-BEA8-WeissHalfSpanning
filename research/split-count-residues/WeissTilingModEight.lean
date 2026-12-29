import Mathlib

namespace WeissTilingModEight

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Profile := List Nat

def zeroProfile : Profile := [0, 0, 0, 0, 0, 0, 0, 0]

def profile (f : Nat → Nat) : Profile := (List.range 8).map f

structure State where
  a : Profile
  b : Profile
  c : Profile
  d : Profile
  e : Profile
  phase : Nat
  deriving DecidableEq

def start : State := ⟨[1, 0, 0, 0, 0, 0, 0, 0], zeroProfile,
  zeroProfile, zeroProfile, zeroProfile, 0⟩

def step (s : State) : State :=
  let prior (i : Nat) := (i + 7) % 8
  ⟨profile fun i => (s.a[prior i]! + s.b[prior i]!) % 8,
    s.a, s.b,
    profile fun i => (s.d[prior i]! + s.e[prior i]! + s.c[prior i]!) % 8,
    s.d, (s.phase + 1) % 4⟩

def state (n : ℕ) : State := (step^[n]) start

def residues (s : State) : Nat × Nat :=
  let k := 2 * s.phase
  let even (j : Nat) := j * s.a[j]! + 4 * s.d[j]!
  let odd (j : Nat) := j * (k + 8 - j) * s.a[j]! + 4 * s.d[j]!
  ((even 1 + even 3 + even 5 + even 7) % 8,
    (odd 1 + odd 3 + odd 5 + odd 7) % 8)

def table : Fin 24 → Nat × Nat :=
  ![(0, 0), (1, 1), (1, 3), (7, 5), (1, 5), (2, 4),
    (4, 2), (1, 3), (3, 7), (1, 3), (3, 7), (0, 4),
    (0, 4), (1, 5), (5, 3), (3, 1), (5, 1), (6, 4),
    (4, 6), (1, 7), (7, 7), (5, 7), (7, 3), (4, 4)]

theorem positive_period : Function.Periodic (fun n : ℕ => state (n + 1)) 96 := by
  have h : state 97 = state 1 := by decide +kernel
  intro n
  change state (n + 96 + 1) = state (n + 1)
  have he : n + 96 + 1 = n + 97 := by omega
  rw [he]
  simpa only [state, Function.iterate_add_apply] using
    congrArg (step^[n]) h

theorem residues_table (s : ℕ) :
    residues (state s) = table ⟨s % 24, Nat.mod_lt _ (by decide)⟩ := by
  cases s with
  | zero => decide
  | succ n =>
    have hfinite : ∀ t : Fin 96,
        residues (state ((t : ℕ) + 1)) =
          table ⟨((t : ℕ) + 1) % 24, Nat.mod_lt _ (by decide)⟩ := by decide +kernel
    have hmod : ((n % 96) + 1) % 24 = (n + 1) % 24 := by
      rw [Nat.add_mod (n % 96), Nat.mod_mod_of_dvd n (by decide : 24 ∣ 96),
        ← Nat.add_mod]
    have hr : state (n % 96 + 1) = state (n + 1) := positive_period.map_mod_nat n
    rw [← hr]
    simpa only [hmod] using hfinite ⟨n % 96, Nat.mod_lt _ (by decide)⟩

end WeissTilingModEight

#print axioms WeissTilingModEight.residues_table
