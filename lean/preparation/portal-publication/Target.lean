import Mathlib

/-- All transpositions in the symmetric group on `Fin n`. -/
def FangXiaOpenTranspositionTiling.transpositions (n : ℕ) : Set (Equiv.Perm (Fin n)) :=
  {t | ∃ i j : Fin n, i ≠ j ∧ t = Equiv.swap i j}

/-- Left tiling with complement `Y`, with uniqueness of the ordered factor pair. -/
def FangXiaOpenTranspositionTiling.isTiling {n : ℕ} (Y : Set (Equiv.Perm (Fin n))) : Prop :=
  ∀ g : Equiv.Perm (Fin n), ∃! pair : Equiv.Perm (Fin n) × Equiv.Perm (Fin n),
    pair.1 ∈ FangXiaOpenTranspositionTiling.transpositions n ∧
      pair.2 ∈ Y ∧ pair.1 * pair.2 = g

/-- Fang–Xia Conjecture 4.1, second clause, on tiling by the transpositions alone. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n → ¬ ∃ Y : Set (Equiv.Perm (Fin n)),
    FangXiaOpenTranspositionTiling.isTiling Y
