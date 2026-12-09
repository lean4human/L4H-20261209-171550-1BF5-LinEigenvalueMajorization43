import Mathlib

open Matrix
open scoped ComplexOrder MatrixOrder

/-- The eigenvalues of a Hermitian matrix in nonincreasing order, with multiplicity.
The empty list is the totalization for non-Hermitian matrices. -/
noncomputable def LinConjecture43.eigDesc {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) : List ℝ :=
  if h : M.IsHermitian then (List.ofFn h.eigenvalues).mergeSort (fun a b => decide (b ≤ a)) else []

/-- Majorization of nonincreasing lists, including equality of their total sums. -/
def LinConjecture43.Majorizes (x y : List ℝ) : Prop :=
  (∀ k : ℕ, 1 ≤ k → k ≤ x.length → (y.take k).sum ≤ (x.take k).sum) ∧ x.sum = y.sum

/-- Lin's Conjecture 4.3 (arXiv:1604.04141v1, §4, p. 6). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ A B : Matrix (Fin n) (Fin n) ℂ, A.PosSemidef → B.PosSemidef → ∀ p : ℝ, 0 < p →
    LinConjecture43.Majorizes
      (LinConjecture43.eigDesc (A ^ 2 + cfc (fun x : ℝ => x ^ p) (CFC.sqrt ((B * A)ᴴ * (B * A)))))
      (LinConjecture43.eigDesc (A ^ 2 + cfc (fun x : ℝ => x ^ p) (CFC.sqrt ((A * B)ᴴ * (A * B)))))
