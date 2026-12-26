import SphericalDesigns.Enclosure.Bessel

/-! Integer tests for arguments measured in millionths and function
values measured in 10⁻⁹⁶. The residual test does not use any division. -/
namespace SphericalDesigns.Construction.Enclosure
open Real Bessel
set_option maxHeartbeats 1450000
set_option maxRecDepth 8192

def W (m : ℕ) := 1001*m
def D : ℕ := 10^9

def initials (m : ℕ) (a b : ℤ) : Prop :=
  let z := trig (W m) D
  10^6 ≤ m ∧ m ≤ 1830*10^6 ∧
  |W m * a * 10^20 - D*z.1| ≤ 10^35 ∧
  |(W m * b - D*a) * 10^20 + D*z.2| ≤ 10^35

def test (m k : ℕ) (a b c : ℤ) : Prop :=
  |(W m:ℤ)*(a+c)-(D:ℤ)*(2*(k:ℤ)+3)*b| ≤ 2^54

instance (m : ℕ) (a b : ℤ) : Decidable (initials m a b) := by unfold initials;infer_instance
instance (m k : ℕ) (a b c : ℤ) : Decidable (test m k a b c) := by unfold test;infer_instance

structure Checked (m : ℕ) (Z : ℕ → ℤ) : Prop where
  init : initials m (Z 0) (Z 1)
  stop : Z 2400 = 0
  tests : ∀ k, k+2 ≤ 2400 → test m k (Z k) (Z (k+1)) (Z (k+2))

noncomputable section

def arg (m : ℕ) : ℝ := (m:ℝ)/10^6
def value (Z : ℕ → ℤ) (k : ℕ) : ℝ := (Z k:ℝ)/scaleJ

lemma arg_eq (m : ℕ) : (W m:ℝ)/D = B*arg m := by
  norm_num [W,D,B,Transition.inflation,arg];ring

variable {m k : ℕ} {Z : ℕ → ℤ}

lemma initials_trig {a b : ℤ} (h : initials m a b) :
    Approx (trig (W m) D) (B*arg m) (1/10^104) := by
  rw [←arg_eq]
  apply trig_correct
  · have := h.1;unfold W;omega
  · decide
  · have := h.2.1;unfold W D;omega

lemma Checked.first (h : Checked m Z) :
    |B*arg m*value Z 0-sin (B*arg m)| ≤ 1/10^89 := by
  have a := (Int.cast_le (R:=ℝ)).mpr h.init.2.2.1
  have b := (initials_trig h.init).1
  push_cast at a
  refine (abs_sub_le _ _ _).trans ((add_le_add ?_ b).trans
    (by norm_num : (1:ℝ)/10^90+1/10^104 ≤ 1/10^89))
  rw [←arg_eq,decode,HR,value,scaleJ]
  unfold D at *
  push_cast at *
  rw [abs_le] at a ⊢
  constructor <;> linarith only [a.1,a.2]

lemma Checked.second (h : Checked m Z) :
    |B*arg m*value Z 1-value Z 0+cos (B*arg m)| ≤ 1/10^89 := by
  have a := (Int.cast_le (R:=ℝ)).mpr h.init.2.2.2
  have b := (initials_trig h.init).2
  push_cast at a
  rw [decode,HR] at b
  rw [←arg_eq] at b ⊢
  unfold D value scaleJ at *
  push_cast at *
  rw [abs_le] at a b ⊢
  constructor <;> linarith only [a.1,a.2,b.1,b.2]

lemma Checked.step (h : Checked m Z) (hk : k+2 ≤ 2400) :
    |B*arg m*(value Z k+value Z (k+2))-(2*(k:ℝ)+3)*value Z (k+1)| ≤ toleranceJ := by
  have a := (Int.cast_le (R:=ℝ)).mpr (h.tests k hk)
  rw [←arg_eq]
  unfold D value scaleJ toleranceJ at *
  push_cast at *
  rw [abs_le] at a ⊢
  constructor <;> linarith only [a.1,a.2]

theorem Checked.real (h : Checked m Z) : NearJ (arg m) (value Z) := by
  have p : (10:ℝ)^6 ≤ m := by exact_mod_cast h.init.1
  have u : (m:ℝ) ≤ 1830*10^6 := by exact_mod_cast h.init.2.1
  refine ⟨by unfold arg;linarith only [p],by unfold arg;linarith only [u],h.first,h.second,
    by simp [value,h.stop],fun _ hk => h.step hk⟩

theorem Checked.correct (h : Checked m Z) (u : k ≤ 2400) :
    |value Z k-J k (arg m)| ≤ 1/10^80 := h.real.bound u

end
end SphericalDesigns.Construction.Enclosure

