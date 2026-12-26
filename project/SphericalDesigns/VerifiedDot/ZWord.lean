import SphericalDesigns.VerifiedDot.Gap

/-! Signed polynomial encoding of a vector. Uniqueness needs a
bound on differences only. It does not require positivity of digits. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 900000

def zword (K n : ℕ) (f : ℕ → ℤ) : ℤ := ∑ i ∈ range n, f i*(2^K)^i

variable {K n b i : ℕ} {f g : ℕ → ℤ}

lemma zcongr (e : ∀ i < n, f i = g i) : zword K n f = zword K n g :=
  sum_congr rfl fun _ hi => congrArg (· * _) (e _ (mem_range.mp hi))

lemma zcast (K n : ℕ) (f : ℕ → ℕ) :
    (word (2^K) f n : ℤ) = zword K n (fun i => (f i:ℤ)) := by
  simp [zword,word_sum]

lemma zadd (K n : ℕ) (f g : ℕ → ℤ) :
    zword K n f + zword K n g = zword K n (fun i => f i+g i) := by
  simp only [zword,add_mul,sum_add_distrib]

lemma zsub (K n : ℕ) (f g : ℕ → ℤ) :
    zword K n f - zword K n g = zword K n (fun i => f i-g i) := by
  simp only [zword,sub_mul,sum_sub_distrib]

lemma zsmul (K n : ℕ) (c : ℤ) (f : ℕ → ℤ) :
    c * zword K n f = zword K n (fun i => c*f i) := by
  simp only [zword,mul_sum,mul_assoc]

lemma zhead (K n : ℕ) (f : ℕ → ℤ) :
    zword K (n+1) f = 2^K*zword K n (fun i => f (i+1)) + f 0 := by
  rw [zword,sum_range_succ',zword,mul_sum,pow_zero,mul_one]
  congr 1
  exact sum_congr rfl fun i _ => by rw [pow_succ]; ring

theorem zzero (bound : ∀ i < n, |f i| < 2^K) (e : zword K n f = 0) (h : i < n) :
    f i = 0 := by
  induction n generalizing f i with
  | zero => omega
  | succ n ih =>
    rw [zhead] at e
    have e0 : f 0 = 0 := by
      refine Int.eq_zero_of_dvd_of_natAbs_lt_natAbs
        (show (2:ℤ)^K ∣ f 0 from ⟨-zword K n (fun i => f (i+1)),by rw [mul_neg]; omega⟩) ?_
      have u := bound 0 (by omega)
      have g : 0 < (2:ℤ)^K := by positivity
      rw [abs_lt] at u
      omega
    cases i with
    | zero => exact e0
    | succ i =>
      rw [e0,add_zero] at e
      exact ih (f:=fun j => f (j+1)) (i:=i) (fun _ l => bound _ (by omega))
        ((mul_eq_zero.mp e).resolve_left (by positivity)) (by omega)

def signedLane (K b X i : ℕ) : ℤ := (lane K (b+1) X i:ℤ) - 2^b
def collect (K n b s X : ℕ) : ℤ :=
  (takeWords K n (b+1) s X:ℤ) - (stripe K n (2^b):ℤ)

lemma signedLane_bound (K b X i : ℕ) : |signedLane K b X i| ≤ 2^b := by
  have t := lane_lt K (b+1) X i
  rw [pow_succ] at t
  have q : (2:ℤ)^b = ((2^b:ℕ):ℤ) := by simp
  unfold signedLane
  rw [abs_le,q];constructor <;> omega

lemma collect_eq (u : b+1 ≤ K) (n s X : ℕ) :
    collect K n b s X = zword K n (fun i => signedLane K b X (i+s)) := by
  rw [collect,takeWords_eq (by omega) _ u,stripe_eq (by omega),zcast,zcast,zsub]
  simp [signedLane]

def small (K n b : ℕ) (z : ℤ) : Bool := decide (z =
  collect K n b 0 (z + (stripe K n (2^b):ℤ)).toNat)

theorem small_spec (u : b+1 ≤ K) (bound : ∀ i < n, |f i| + 2^b < 2^K)
    (e : small K n b (zword K n f) = true) (h : i < n) : |f i| ≤ 2^b := by
  let X := (zword K n f + (stripe K n (2^b):ℤ)).toNat
  have a : zword K n f = zword K n (signedLane K b X) := by
    unfold small at e
    simpa only [collect_eq u,add_zero,X] using (of_decide_eq_true e)
  have p := sub_eq_zero.mpr a
  rw [zsub] at p
  have y := zzero (fun j l => (abs_sub ..).trans_lt
    ((add_le_add le_rfl (signedLane_bound K b X j)).trans_lt (bound j l))) p h
  rw [sub_eq_zero.mp y]
  exact signedLane_bound ..

end SphericalDesigns.VerifiedDot
