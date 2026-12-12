import Mathlib

open Filter Topology
open scoped BigOperators

/-- `BinaryTree.nil` is one leaf. An internal node applies the bilinear map
    to the values of its left and right subtrees. -/
noncomputable def buiEvaluate {d : ℕ} (coeff : Fin d → Fin d → Fin d → ℝ)
    (seed : Fin d → ℝ) : BinaryTree Unit → Fin d → ℝ
  | .nil => seed
  | .node _ left right => fun k =>
      ∑ i : Fin d, ∑ j : Fin d,
        coeff k i j * buiEvaluate coeff seed left i * buiEvaluate coeff seed right j

/-- An output vertex points to each input coordinate of a positive term. -/
def buiDependencyEdge {d : ℕ} (coeff : Fin d → Fin d → Fin d → ℝ)
    (k i : Fin d) : Prop :=
  ∃ j : Fin d, 0 < coeff k i j ∨ 0 < coeff k j i

/-- Two vertices are in the same component if each is reachable from the other. -/
def buiSameComponent {d : ℕ} (coeff : Fin d → Fin d → Fin d → ℝ)
    (k i : Fin d) : Prop :=
  Relation.ReflTransGen (buiDependencyEdge coeff) k i ∧
    Relation.ReflTransGen (buiDependencyEdge coeff) i k

/-- The component of `k` contains the output and both inputs of a positive term. -/
def buiStronglySelfDependent {d : ℕ} (coeff : Fin d → Fin d → Fin d → ℝ)
    (k : Fin d) : Prop :=
  ∃ output i j : Fin d, buiSameComponent coeff k output ∧
    buiSameComponent coeff k i ∧ buiSameComponent coeff k j ∧ 0 < coeff output i j

/-- For positive `n`, the set of values is finite and nonempty, so its supremum
    is the maximum over all bracketings at coordinate `k`. -/
noncomputable def buiCoordinateMaximum {d : ℕ} (coeff : Fin d → Fin d → Fin d → ℝ)
    (seed : Fin d → ℝ) (k : Fin d) (n : ℕ) : ℝ :=
  sSup {value : ℝ | ∃ tree : BinaryTree Unit,
    tree.numLeaves = n ∧ buiEvaluate coeff seed tree k = value}

/-- Bui's conjectured exponential lower bound in Section Four, subsection One. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (coeff : Fin d → Fin d → Fin d → ℝ) (seed : Fin d → ℝ),
    0 < d → (∀ k, 0 < seed k) → (∀ k i j, 0 ≤ coeff k i j) →
    ∀ k : Fin d, buiStronglySelfDependent coeff k →
      ∃ rate : ℝ,
        Tendsto (fun n : ℕ =>
          Real.rpow (buiCoordinateMaximum coeff seed k (n + 1)) (1 / ((n : ℝ) + 1)))
          atTop (𝓝 rate) ∧
        ∃ a : ℝ, 0 < a ∧ ∀ n : ℕ, 0 < n →
          a * rate ^ n ≤ buiCoordinateMaximum coeff seed k n
