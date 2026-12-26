import SphericalDesigns.VerifiedDot.Down

/-! Extract an initial segment from a signed encoded row. The offset
covers the entire row, including the part above the cutoff. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 1200000

def clip (K n l p : ℕ) (x : ℤ) :=
  collect K l p 0 (x + (stripe K n (2^p) : ℤ)).toNat

variable {K n l p : ℕ} {f : ℕ → ℤ}

lemma clip_eq (k : p+1 ≤ K) (cut : l ≤ n) (hf : ∀ i < n, |f i| < 2^p) :
    clip K n l p (zword K n f) = zword K l f := by
  have e := down_eq (K:=K) (d:=0) (p:=p) (n:=n) (f:=f) (by omega) hf
  let X := (zword K n f + (stripe K n (2^p):ℤ)).toNat
  have a : zword K n (signedLane K p X) = zword K n f := by
    simpa only [down,collect_eq k,Nat.shiftRight_zero,add_zero,pow_zero,
      Int.ediv_one,X] using e
  rw [←sub_eq_zero,zsub] at a
  have g (i) (u : i < n) :
      |signedLane K p X i - f i| < 2^K := by
    refine (abs_sub ..).trans_lt ?_
    have v := add_lt_add_of_le_of_lt (signedLane_bound K p X i) (hf i u)
    exact v.trans_le (by rw [←mul_two,←pow_succ];exact pow_le_pow_right₀ (by norm_num) k)
  rw [clip,collect_eq k]
  exact zcongr fun i u => sub_eq_zero.mp (zzero g a (u.trans_le cut))

end SphericalDesigns.VerifiedDot
