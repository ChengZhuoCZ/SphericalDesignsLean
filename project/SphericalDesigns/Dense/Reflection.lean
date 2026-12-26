import SphericalDesigns.Dense.Gap
import SphericalDesigns.Dense.Flux

/-! Extend a parity half-grid to all Fourier frequencies. The unique
central entry in the even case is represented only once. -/
namespace SphericalDesigns.Dense.Difference
open Finset
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def last (d p : ℕ) := 2*(d-1)+p
def start (d p : ℕ) := d-1+p
def sign (p : ℕ) := (-1:ℝ)^p
def Parity (N p : ℕ) (y : Vec) := ∀ i ≤ N, y (N-i) = sign p * y i

def mirror (d p : ℕ) (f : Vec) (i : ℕ) :=
  if start d p ≤ i then f (i-start d p)
  else sign p * f (d-1-i)

variable {d p j i s N : ℕ} {f : Vec}

lemma sign_sq (p : ℕ) : sign p * sign p = 1 := by simp [sign,←mul_pow]
lemma sign_abs (p : ℕ) : |sign p| = 1 := by simp [sign]

lemma mirror_at (d p : ℕ) (f : Vec) (i : ℕ) :
    mirror d p f (start d p+i) = f i := by simp [mirror]

theorem mirror_parity (a : 2 ≤ d) (b : p ≤ 1) (f : Vec) :
    Parity (last d p) p (mirror d p f) := by
  intro i h
  unfold mirror
  unfold start last at *
  split_ifs with k z z
  · have t : p = 0 := by omega
    rw [show 2*(d-1)+p-i = i by omega,t]
    simp [sign]
  · rw [show 2*(d-1)+p-i-(d-1+p) = d-1-i by omega,←mul_assoc,sign_sq,one_mul]
  · rw [show d-1-(2*(d-1)+p-i) = i-(d-1+p) by omega]
  · omega

lemma Parity.reversed (r : Parity N p f) (hi : i ≤ N) :
    forward N f (N-i) = sign p * backward N f i := by
  rw [forward,backward,r _ hi,Nat.cast_sub hi]
  by_cases e : i = 0
  · subst i;simp
  have t : N-i+1 = N-(i-1) := by omega
  rw [t,r _ (by omega)]
  ring

lemma Parity.opposite (r : Parity N p f) (hi : i ≤ N) :
    backward N f (N-i) = sign p * forward N f i := by
  have e := r.reversed (show N-i ≤ N by omega)
  rw [Nat.sub_sub_self hi] at e
  rw [e,←mul_assoc,sign_sq,one_mul]

lemma Parity.shifted (r : Parity N p f) (s : ℕ) : Parity N p (shift N s f) := by
  intro i hi
  rw [shift,shift,lap,lap,r.reversed hi,r.opposite hi,r _ hi];ring

def integerVec (z : Column) : Vec := fun i => (z i:ℝ)
def doubled (d p : ℕ) (z : Column) := mirror d p (integerVec z)

lemma right_forward (a : 2 ≤ d) (_m : i < d) (p : ℕ) (z : Column) :
    forward (last d p) (doubled d p z) (start d p+i) = (edge d p z i:ℝ) := by
  rw [forward,doubled,mirror_at,add_assoc (start d p) i 1,mirror_at]
  simp only [edge,integerVec,last,start]
  push_cast
  rw [Nat.cast_sub (by omega : 1 ≤ d)]
  push_cast;ring

lemma mirror_neighbour (a : 2 ≤ d) (b : p ≤ 1) (z : Column) :
    doubled d p z (start d p-1) = ((if p=0 then z 1 else -z 0:ℤ):ℝ) := by
  unfold doubled mirror start
  rw [if_neg (by omega)]
  rcases show p=0 ∨ p=1 by omega with rfl|rfl
  · rw [show d-1-(d-1+0-1)=1 by omega];simp [sign,integerVec]
  · rw [show d-1-(d-1+1-1)=0 by omega];simp [sign,integerVec]

lemma right_backward (a : 2 ≤ d) (b : p ≤ 1) (m : i < d) (z : Column) :
    backward (last d p) (doubled d p z) (start d p+i) = -(prevEdge d p z i:ℝ) := by
  cases i with
  | zero =>
    rw [add_zero,backward,mirror_neighbour a b,show doubled d p z (start d p) = (z 0:ℝ) from
      mirror_at d p (integerVec z) 0,prevEdge,if_pos rfl]
    unfold start last
    push_cast
    rw [Nat.cast_sub (by omega : 1 ≤ d)]
    push_cast;ring
  | succ i =>
    rw [backward,prevEdge,if_neg (by omega),Nat.succ_sub_one,Nat.add_succ,Nat.succ_sub_one]
    rw [←Nat.add_succ,doubled,mirror_at,mirror_at]
    simp only [edge,integerVec,last,start]
    push_cast
    rw [Nat.cast_sub (by omega : 1 ≤ d)]
    push_cast;ring

lemma right_shift (a : 2 ≤ d) (b : p ≤ 1) (m : i < d) (s : ℕ) (z : Column) :
    shift (last d p) s (doubled d p z) (start d p+i) = (defect d p s z i:ℝ) := by
  rw [shift,lap,right_forward a m,right_backward a b m,doubled,mirror_at]
  simp only [defect,integerVec,eig]
  push_cast;ring

theorem full_bound (a : 2 ≤ d) (b : p ≤ 1) (z : Column)
    (h : ∀ i < d, |defect d p s z i| ≤ 2^22) :
    ∀ i < last d p + 1, |shift (last d p) s (doubled d p z) i| ≤ 2^22 := by
  have t (i : ℕ) (r : start d p ≤ i) (m : i ≤ last d p) :
      |shift (last d p) s (doubled d p z) i| ≤ 2^22 := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le r
    have v : k < d := by unfold last start at m;omega
    rw [right_shift a b v];exact_mod_cast h _ v
  intro i hi
  by_cases q : start d p ≤ i
  · exact t i q (by omega)
  have w := (mirror_parity a b (integerVec z)).shifted s i (by omega)
  have e := t (last d p-i) (by unfold last start at *;omega) (Nat.sub_le _ _)
  unfold doubled at e ⊢
  rwa [w,abs_mul,sign_abs,one_mul] at e

end
end SphericalDesigns.Dense.Difference
