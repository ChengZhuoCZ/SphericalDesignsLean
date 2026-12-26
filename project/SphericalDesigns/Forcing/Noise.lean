import SphericalDesigns.Forcing.Reflection

/-! The product of each source envelope with the corresponding
kernel widths gives all 256 local error bounds at once. -/
namespace SphericalDesigns.Construction.Forcing
open Finset Projector Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

def envelope (W : Limits) (k j : ℕ) : ℤ :=
  |readNum (W.source k).mid j| + readNum (W.source k).rad j +
    if k = 0 then |readNum W.A j| + |readNum W.B j| else 0
def sizes (X : ℕ) := absWord 160 256 36 (bundle X)
def envWord (W : Limits) (k : ℕ) :=
  sizes (W.source k).mid + bundle (W.source k).rad +
    if k = 0 then sizes W.A + sizes W.B else 0

lemma sizes_eq (X : ℕ) : sizes X = zword 160 256 (fun j => |readNum X j|) := by
  rw [sizes,bundle,collect_eq (by decide : 35+1 ≤ 160)]
  exact absWord_eq (by decide) (fun _ _ => (signedLane_bound ..).trans_lt (by norm_num))

lemma env_eq (W : Limits) (k : ℕ) : envWord W k = zword 160 256 (envelope W k) := by
  rw [envWord,sizes_eq,bundle,collect_eq (by decide : 35+1 ≤ 160),zadd]
  by_cases h : k = 0
  · rw [if_pos h,sizes_eq,sizes_eq,zadd,zadd]
    exact zcongr fun j _ => by simp only [envelope,h,if_true];rfl
  · rw [if_neg h,add_zero]
    exact zcongr fun j _ => by simp only [envelope,if_neg h,add_zero];rfl

lemma env_bound (W : Limits) (k j : ℕ) : |envelope W k j| ≤ 2^37 := by
  have m (X : ℕ) : |readNum X j| ≤ 2^35 := signedLane_bound ..
  have a := m (W.source k).mid
  have b := m (W.source k).rad
  have t := m W.A
  have u := m W.B
  unfold envelope
  have := abs_nonneg (readNum (W.source k).mid j)
  have := abs_nonneg (readNum W.A j)
  have := abs_nonneg (readNum W.B j)
  rw [abs_le] at b ⊢
  split_ifs <;> omega

def noiseEntry (D j : ℕ) := if j=0 then (0:ℤ) else raw D j+3
def noiseWord (D : ℕ) :=
  trim D + 2^160*(3*(stripe 160 255 1:ℤ))
lemma noise_eq (D : ℕ) : noiseWord D = zword 160 256 (noiseEntry D) := by
  have e : 2^160*(3*(stripe 160 255 1:ℤ)) = zword 160 256 (fun j => if j=0 then 0 else 3) := by
    rw [stripe_eq (by decide : 0 < 160),zcast,zsmul,show 256=255+1 by rfl,
      zhead 160 255 (fun j => if j=0 then 0 else 3)]
    simp
  rw [noiseWord,trim_eq,e,zadd]
  apply zcongr
  intro i _
  unfold noiseEntry ringEntry
  split <;> simp

lemma noise_bound (D j : ℕ) : |noiseEntry D j| ≤ 2^57 := by
  have a : |raw D j| ≤ 2^56 := signedLane_bound ..
  rw [noiseEntry,abs_le];rw [abs_le] at a;split <;> omega

def err (T : Bank) (W : Limits) (s : Bool) (k : ℕ) :=
  conv 256 256 (envelope W k) (noiseEntry (T (family k) s).d)
def errors (T : Bank) (W : Limits) (s : Bool) (j : ℕ) :=
  ∑ k ∈ range 18, err T W s k j
def errWord (T : Bank) (W : Limits) (s : Bool) :=
  spend (fun k => (envWord W k*noiseWord (T (family k) s).d,0)) 18 |>.1

lemma errWord_eq (T : Bank) (W : Limits) (s : Bool) :
    errWord T W s = zword 160 512 (errors T W s) := by
  simp only [errWord,spend_eq,env_eq,noise_eq,multiply]
  simp only [zword,errors,sum_mul]
  rw [sum_comm];rfl

lemma errors_bound (T : Bank) (W : Limits) (s : Bool) (j : ℕ) : |errors T W s j| < 2^108 := by
  refine (abs_sum_le_sum_abs ..).trans_lt ?_
  have t (k : ℕ) (_ : k ∈ range 18) : |err T W s k j| ≤ 256*((2:ℤ)^37*2^57) :=
    conv_bound (fun p _ => env_bound W k p) (fun p _ => noise_bound (T (family k) s).d p) j
  exact (sum_le_sum t).trans_lt (by norm_num)

def getErr (T : Bank) (W : Limits) (s : Bool) :=
  signedLane 160 108 (offsetWord 160 512 108 (errWord T W s))

theorem getErr_eq (T : Bank) (W : Limits) (s : Bool) {j : ℕ} (u : j < 256) :
    getErr T W s j = errors T W s j := by
  have h (i : ℕ) (_ : i < 512) := errors_bound T W s i
  have t : j < 512 := by omega
  rw [getErr,errWord_eq,offset_eq (by decide) h,signedLane,lane,
    digit_word (by norm_num : 1 < (2:ℕ)^160)
      (fun i l => (offset_bound h i l).trans_le (by norm_num)) t,
    Nat.mod_eq_of_lt (offset_bound h _ t),offset_digit h _ t,add_sub_cancel_right]

end
end SphericalDesigns.Construction.Forcing
