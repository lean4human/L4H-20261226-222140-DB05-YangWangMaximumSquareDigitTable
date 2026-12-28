import Target
import Mathlib
namespace Yang

def bad (p a b : ℕ) : Bool :=
  decide (a / p / 10 = b / p / 10 ∧ b / p % 10 ≤ 5)

lemma middle {p a b t : ℕ} (h : bad p a b = true) (l : a ≤ t) (r : t ≤ b) :
    t / p % 10 ≤ 5 := by
  obtain ⟨e,v⟩ := of_decide_eq_true h
  have h1 : a / p ≤ t / p := Nat.div_le_div_right l
  have h2 : t / p ≤ b / p := Nat.div_le_div_right r
  omega

lemma reflect (T y p : ℕ) (d : p*10 ∣ T) (l : y ≤ T) :
    y^2 / p % 10 = (T-y)^2 / p % 10 := by
  have e : (T-y)^2 + T*(2*y) = y^2 + T*T := by
    have u := Nat.sub_add_cancel l
    nlinarith [congrArg (fun z => z^2) u,congrArg (fun z => z*y) u]
  have t := congrArg (fun z => z % (p*10)) e
  rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left d _),add_zero,Nat.mod_mod,
    Nat.add_mod, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left d _),add_zero,Nat.mod_mod] at t
  rw [← Nat.mod_mul_right_div_self,← Nat.mod_mul_right_div_self,t]

def test (T l r i : ℕ) : Bool :=
  let p := 10^i
  decide (p ≤ (T-r)^2) &&
    (bad p ((T-r)^2) ((T-l)^2) ||
     (decide (T % (p*10) = 0) && bad p (l^2) (r^2)))

def Clear (d l r : ℕ) : Prop :=
  ∀ y, yangAdmissible d y → l ≤ 10^d-y → 10^d-y ≤ r → False

lemma exclude (d l r i : ℕ) (h : test (10^d) l r i = true) : Clear d l r := by
  intro y hy a b
  have u := hy.2.1
  simp only [test,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at h
  have v : (10^d-r)^2 ≤ y^2 := Nat.pow_le_pow_left (by omega) _
  have w := hy.2.2 i (h.1.trans v)
  apply (not_le_of_gt w)
  rcases h.2 with f|⟨f,g⟩
  · exact middle f v (Nat.pow_le_pow_left (by omega) _)
  · rw [reflect (10^d) y _ (Nat.dvd_of_mod_eq_zero f) u.le]
    exact middle g (Nat.pow_le_pow_left a _) (Nat.pow_le_pow_left b _)

def run (T r : ℕ) : ℕ → List (ℕ × ℕ) → Bool
  | l, [] => decide (r < l)
  | l, (b,i)::xs => test T l b i && run T r (b+1) xs

lemma block (d l r : ℕ) (xs : List (ℕ × ℕ)) (h : run (10^d) r l xs = true) :
    Clear d l r := by
  induction xs generalizing l with
  | nil =>
    simp [run] at h
    intro y _ a b
    omega
  | cons x xs ih =>
    rcases x with ⟨b,i⟩
    rw [run,Bool.and_eq_true] at h
    intro y hy a z
    by_cases t : 10^d-y ≤ b
    · exact exclude d l b i h.1 y hy a t
    exact ih (b+1) h.2 y hy (by omega) z

lemma join {d l m r : ℕ} (h : Clear d l m) (g : Clear d (m+1) r) : Clear d l r := by
  intro y hy a b
  by_cases t : 10^d-y ≤ m
  · exact h y hy a t
  exact g y hy (by omega) b

lemma finish (d x : ℕ) (b : 10^(d-1) ≤ x) (u : x < 10^d)
    (v : ∀ i : Fin (2*d), 10^i.val ≤ x^2 → 5 < x^2 / 10^i.val % 10)
    (w : Clear d 1 (10^d-x-1)) : yangMaximum d x := by
  constructor
  · refine ⟨b,u,fun i h => v ⟨i,?_⟩ h⟩
    by_contra! t
    have g := Nat.pow_le_pow_right (by decide : 0 < 10) t
    rw [mul_comm, pow_mul] at g
    exact (not_le_of_gt (Nat.pow_lt_pow_left u (by decide : 2 ≠ 0))) (g.trans h)
  · intro y hy
    have := hy.2.1
    exact le_of_not_gt fun e => w y hy (by omega) (by omega)
end Yang
