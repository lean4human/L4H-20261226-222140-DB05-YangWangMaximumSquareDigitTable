import Mathlib.Data.Nat.Basic

def yangAdmissible (d x : ℕ) : Prop :=
  10 ^ (d - 1) ≤ x ∧ x < 10 ^ d ∧
    ∀ i : ℕ, 10 ^ i ≤ x ^ 2 → 5 < (x ^ 2 / 10 ^ i) % 10

def yangMaximum (d x : ℕ) : Prop :=
  yangAdmissible d x ∧ ∀ y : ℕ, yangAdmissible d y → y ≤ x

def yangData : List ℕ :=
  [3,83,937,9833,98336,998333,9994833,99983333,999939437,9999833333,99998333336,999998333333,9999983333336,99999983333333,999999833333336,9999999833333333,99999998333333336,999999998333333333,9999999983333333336,99999999983333333333,999999999833333333336]

def wishpool_target_prop : Prop :=
  ∀ i : Fin yangData.length, yangMaximum (i.val + 1) (yangData.get i)
