import Mathlib

open scoped BigOperators

/-- An ordered allocation covers every item exactly once and may contain empty bundles. -/
def AnholcerMatroidEF1.IsPartition {m n : ℕ} (X : Fin n → Finset (Fin m)) : Prop :=
  (∀ i j : Fin n, i ≠ j → Disjoint (X i) (X j)) ∧
    (∀ e : Fin m, ∃ i : Fin n, e ∈ X i)

/-- Every part of a coloring is independent in the same matroid. -/
def AnholcerMatroidEF1.IndependentPartition {m q : ℕ} (M : Matroid (Fin m))
    (X : Fin q → Finset (Fin m)) : Prop :=
  AnholcerMatroidEF1.IsPartition X ∧ ∀ i : Fin q, M.Indep (X i : Set (Fin m))

/-- The least number of independent parts, with infinity when no finite coloring exists. -/
noncomputable def AnholcerMatroidEF1.chromaticNumber {m : ℕ} (M : Matroid (Fin m)) : ℕ∞ :=
  sInf {c : ℕ∞ | ∃ q : ℕ, c = (q : ℕ∞) ∧
    ∃ X : Fin q → Finset (Fin m), AnholcerMatroidEF1.IndependentPartition M X}

/-- Each agent's actual bundle must be independent in that agent's own matroid. -/
def AnholcerMatroidEF1.Feasible {m n : ℕ} (M : Fin n → Matroid (Fin m))
    (X : Fin n → Finset (Fin m)) : Prop :=
  AnholcerMatroidEF1.IsPartition X ∧ ∀ i : Fin n, (M i).Indep (X i : Set (Fin m))

/-- Extend nonnegative singleton weights additively to bundles. -/
def AnholcerMatroidEF1.value {m n : ℕ} (w : Fin n → Fin m → NNReal) (i : Fin n)
    (S : Finset (Fin m)) : NNReal :=
  ∑ e ∈ S, w i e

/-- For goods, the item may be removed from the bundle being compared. -/
def AnholcerMatroidEF1.GoodsEF1 {m n : ℕ} (w : Fin n → Fin m → NNReal)
    (X : Fin n → Finset (Fin m)) : Prop :=
  ∀ i j : Fin n, X j = ∅ ∨
    ∃ g ∈ X j, AnholcerMatroidEF1.value w i (X j \ {g}) ≤ AnholcerMatroidEF1.value w i (X i)

/-- For chores, the item may be removed from the comparing agent's own bundle. -/
def AnholcerMatroidEF1.ChoresEF1 {m n : ℕ} (w : Fin n → Fin m → NNReal)
    (X : Fin n → Finset (Fin m)) : Prop :=
  ∀ i j : Fin n, i ≠ j → X i = ∅ ∨
    ∃ c ∈ X i, AnholcerMatroidEF1.value w i (X i \ {c}) ≤ AnholcerMatroidEF1.value w i (X j)

/-- Conjecture 4 asserts existence separately for goods and for chores. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 0 < n →
    ∀ M : Fin n → Matroid (Fin m),
      (∀ i : Fin n, (M i).E = Set.univ) →
      (∀ i : Fin n, AnholcerMatroidEF1.chromaticNumber (M i) ≤ (n : ℕ∞)) →
      ∀ w : Fin n → Fin m → NNReal,
        (∃ X : Fin n → Finset (Fin m), AnholcerMatroidEF1.Feasible M X ∧
          AnholcerMatroidEF1.GoodsEF1 w X) ∧
        (∃ X : Fin n → Finset (Fin m), AnholcerMatroidEF1.Feasible M X ∧
          AnholcerMatroidEF1.ChoresEF1 w X)
