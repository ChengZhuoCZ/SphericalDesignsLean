import SphericalDesigns.VerifiedDot.ZIndex

/-! Round all fields down on a dyadic grid by one shift and mask.
The values are signed, so the offset is a multiple of the divisor. -/
namespace SphericalDesigns.VerifiedDot
open Finset
set_option maxHeartbeats 1300000

def down (K n p d : ℕ) (x : ℤ) :=
  collect K n p 0 ((x + (stripe K n (2^(p+d)):ℤ)).toNat >>> d)

variable {K n p d j : ℕ} {f : ℕ → ℤ}

lemma low_after_shift (k : p+d+1 ≤ K) (X j : ℕ) :
    lane K (p+1) (X >>> d) j = lane K (p+d+1) X j / 2^d := by
  have dv (l : ℕ) (h : l ≤ K) : lane K l X j = (X / (2^K)^j) % 2^l := by
    rw [lane,digit,Nat.mod_mod_of_dvd _ (pow_dvd_pow _ h)]
  rw [dv _ k,lane,digit,Nat.mod_mod_of_dvd _ (pow_dvd_pow _ (by omega : p+1 ≤ K)),
    Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,mul_comm (2^d),←Nat.div_div_eq_div_mul,
    show p+d+1=d+(p+1) by omega,pow_add (2:ℕ) d (p+1),Nat.mod_mul,
    Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt (Nat.mod_lt _ (by positivity)),zero_add]

lemma shifted_signed (k : p+d+1 ≤ K) (X j : ℕ) :
    signedLane K p (X >>> d) j = signedLane K (p+d) X j / 2^d := by
  unfold signedLane
  rw [low_after_shift k,Int.natCast_ediv]
  push_cast
  rw [pow_add,Int.sub_mul_ediv_right _ _ (by positivity)]

theorem down_eq (k : p+d+1 ≤ K) (hf : ∀ i < n, |f i| < 2^(p+d)) :
    down K n p d (zword K n f) = zword K n (fun i => f i / 2^d) := by
  let g := fun i => (f i+2^(p+d)).toNat
  have h (i) (u : i < n) : (g i:ℤ) = f i+2^(p+d) := by
    dsimp only [g]
    exact Int.toNat_of_nonneg (by have := (abs_lt.mp (hf i u)).1;omega)
  have q (i) (u : i < n) : g i < 2^(p+d+1) := by
    have w := h i u
    have r := (abs_lt.mp (hf i u)).2
    have l : (2:ℤ)^(p+d) = ((2^(p+d):ℕ):ℤ) := by simp
    rw [pow_succ]
    omega
  have e : (zword K n f + (stripe K n (2^(p+d)):ℤ)).toNat = word (2^K) g n := by
    apply_fun (Nat.cast (R:=ℤ)) using Nat.cast_injective
    rw [stripe_eq (by omega),zcast,zcast,zadd]
    have a : zword K n (fun i => f i + ((2^(p+d):ℕ):ℤ)) = zword K n (fun i => (g i:ℤ)) :=
      zcongr (fun i l => by simpa using (h i l).symm)
    rw [a,←zcast,Int.toNat_natCast]
  rw [down,e,collect_eq (by omega)]
  apply zcongr
  intro i l
  have r : 1 < (2:ℕ)^K := one_lt_pow₀ (by decide) (by omega)
  rw [add_zero,shifted_signed k,signedLane,lane,digit_word r
    (fun j a => (q j a).trans_le (Nat.pow_le_pow_right (by decide) k)) l,
    Nat.mod_eq_of_lt (q i l),h i l,add_sub_cancel_right]

end SphericalDesigns.VerifiedDot
