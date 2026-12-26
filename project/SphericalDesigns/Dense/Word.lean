import SphericalDesigns.Dense.Basic
import SphericalDesigns.VerifiedDot.Block

/-! Reading the signed digits, including initial or trailing zero padding. -/
namespace SphericalDesigns.Dense
open VerifiedDot Finset
noncomputable section
set_option maxHeartbeats 1800000
variable {d n u x : ℕ} {f : ℕ → ℤ}

lemma ones_eq (d : ℕ) : Dense.ones d = VerifiedDot.ones (2^256) d := by
  change ((1:ℕ) <<< (256*d) - 1) / (2^256 - 1) = _
  rw [Nat.shiftLeft_eq,one_mul,pow_mul]
  rfl

lemma stripe_eq (d : ℕ) : Dense.stripe d = VerifiedDot.stripe 256 d (2^112) := by
  change (Dense.ones d <<< 112) = _
  rw [Nat.shiftLeft_eq,ones_eq];rfl

lemma sweep_eq (d x : ℕ) : sweep d x = takeWords 256 d 113 0 x := by
  change x &&& (Dense.ones d * (2^113 - 1)) = _
  simp [ones_eq,takeWords,VerifiedDot.stripe,Nat.and_comm]

lemma bits_eq (x u : ℕ) : bits (256*u) x = lane 256 113 x u := by
  change x >>> (256*u) &&& (2^113-1) = _
  rw [Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow,pow_mul,
    lane,digit,Nat.mod_mod_of_dvd _ (pow_dvd_pow _ (by decide : 113 ≤ 256))]

lemma entry_eq (d u x : ℕ) :
    Dense.entry d u x = signedLane 256 112 (x + Dense.stripe d) u := by
  change (bits (256*u) (x+Dense.stripe d):ℤ) - ((2^112:ℕ):ℤ) = _
  rw [bits_eq];simp [signedLane]

lemma bound_entry (d u x : ℕ) : |Dense.entry d u x| ≤ 2^112 := by
  rw [entry_eq]; exact signedLane_bound ..

theorem reconstruct (h : fits d x = true) :
    (x:ℤ) = zword 256 d (fun i => Dense.entry d i x) := by
  have w : sweep d (x+Dense.stripe d) = x+Dense.stripe d := Nat.beq_eq.mp h
  have e := collect_eq (K:=256) (b:=112) (by decide) d 0 (x+Dense.stripe d)
  rw [collect,show 112+1=113 by rfl,← sweep_eq,w,Nat.cast_add,← Dense.stripe_eq,
    add_sub_cancel_right] at e
  simp only [add_zero] at e
  simpa only [entry_eq] using e

lemma word_pad (h : n ≤ d) (f : ℕ → ℤ) :
    zword 256 n f = zword 256 d (fun i => if i < n then f i else 0) := by
  unfold zword
  rw [←sum_subset (s₁:=range n) (s₂:=range d) (range_mono h)
    (f:=fun i => (if i < n then f i else 0)*(2^256:ℤ)^i) (by
      intro i _ e
      simp only [if_neg (mt mem_range.mpr e),zero_mul])]
  exact sum_congr rfl fun i hi => by rw [if_pos (mem_range.mp hi)]

lemma bits_offset (h : ∀ i < d, |f i| < 2^112) (hu : u < d) :
    (bits (256*u) (Dense.stripe d + zword 256 d f : ℤ).toNat : ℤ) = 2^112 + f u := by
  rw [bits_eq,Dense.stripe_eq,add_comm]
  change (lane 256 113 (offsetWord 256 d 112 (zword 256 d f)) u:ℤ) = _
  rw [offset_eq (by decide) h,lane,digit_word (by decide : 1 < (2:ℕ)^256)
    (fun j e => (offset_bound h j e).trans_le (by decide : 2^(112+1) ≤ (2:ℕ)^256)) hu,
    Nat.mod_eq_of_lt (offset_bound h u hu),offset_digit h u hu,add_comm]

lemma every_eq (p : ℕ → Bool) (n : ℕ) :
    every p n = true ↔ ∀ i < n, p i = true := by
  induction n with
  | zero => simp [every]
  | succ n ih =>
    change (p n && every p n) = true ↔ _
    rw [Bool.and_eq_true,ih,Nat.forall_lt_succ_right,and_comm]

end
end SphericalDesigns.Dense
