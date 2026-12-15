import Mathlib

noncomputable def tailProb (j : ℕ) (x : ℝ) : ℝ :=
  1 - Real.exp (-x) * ∑ i ∈ Finset.range j, x^i / Nat.factorial i

def meanEq (d : ℕ) (x : ℝ) : Prop :=
  0 < x ∧ x * tailProb d x / tailProb (d+1) x = 2 * (d : ℝ)

noncomputable def correction (d : ℕ) (u : ℝ) : ℝ :=
  ((d : ℝ)-1)*u/(1-u)*Real.log u - 2*Real.log (1-u)

noncomputable def etaBound (d : ℕ) (b : ℝ) : ℝ :=
  max (correction d b) (correction d (2*b))

noncomputable def entropyTerm (u : ℝ) :=
  -u*Real.log u - (1-u)*Real.log (1-u)

noncomputable def psiBound (d : ℕ) (x η u : ℝ) : ℝ :=
  -((d : ℝ)-1)*entropyTerm u - Real.log (Nat.factorial (d+1)) + u*(1+x+η) +
  (1-u)*(((d : ℝ)+1)*Real.log (d+1) - d + Real.log (Real.exp x - 1 - x) -
    ((d : ℝ)+1)*Real.log x)

noncomputable def upperRate (d : ℕ) : ℝ :=
  if d = 2 then
    let f := psiBound d (7/4) (etaBound d (1/25))
    max (f (1/12)) (f (1/6))
  else if d = 3 then
    let f := psiBound d (5/2) (etaBound d (1/7))
    max (f (1/6)) (f (1/3))
  else 1 - Real.log (Nat.factorial (d+1)) + etaBound d (((d : ℝ)-2)/(2*d))

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ x : ℝ, meanEq d x →
    let b : ℝ := (2*d/Real.exp 1)^d * (Real.exp x * tailProb (d+1) x) / x^(2*d)
    upperRate d < Real.log b