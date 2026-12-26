import SphericalDesigns.Dense.Quadratic
import SphericalDesigns.Dense.Probe

/-! Decode the supplementary checks. In particular all start and
end points of the vector recurrences refer to the same coefficients. -/
namespace SphericalDesigns.Dense
open VerifiedDot Finset
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

variable {d n b s i : ℕ} {z : ℤ} {f : Column}

lemma cut_eq (h : ∀ j < d, |f j| < 2^112) (m : n+s ≤ d) :
    cut d s n (zword 256 d f) = zword 256 n (fun i => f (i+s)) := by
  have a : band n = VerifiedDot.stripe 256 n (2^113-1) := by
    change Dense.ones n * (2^113-1) = _
    rw [ones_eq];rfl
  simp only [cut,a,Dense.stripe_eq]
  exact block_eq (by decide : 112+1 ≤ 256) h m

lemma Code.cut (c : Code d b z) (r : b ≤ 111) (m : n+s ≤ d) :
    Dense.cut d s n z = zword 256 n (fun i => field d b z (i+s)) := by
  conv_lhs => rw [c.eq (by omega)]
  exact cut_eq (fun i _ => (field_bound ..).trans_lt ((pow_le_pow_right₀
    (by norm_num : (1:ℤ) ≤ 2) r).trans_lt (by norm_num))) m

lemma Code.head (c : Code d b z) (r : b ≤ 111) :
    head1 d z = zword 256 (d-1) (field d b z) :=
  c.cut r (by omega)

lemma Code.tail (c : Code d b z) (r : b ≤ 111) (m : 0 < d) :
    tail1 d z = zword 256 (d-1) (fun i => field d b z (i+1)) :=
  c.cut r (by omega)

lemma Code.at_one (c : Code d b z) (r : b ≤ 111) (m : s < d) :
    Dense.cut d s 1 z = field d b z s := by
  rw [c.cut r (by omega)]
  simp [zword]

lemma Code.first (c : Code d b z) (r : b ≤ 111) (m : 0 < d) :
    init1 d z = field d b z 0 := c.at_one r m

lemma mid_eq (c : Code d 83 z) (h : midOk d z = true) (m : i < d) :
    field d 83 z i = (-1:ℤ)^i * one := by
  rw [midOk,decide_eq_true_eq,c.first (by decide) (by omega),
    c.head (by decide),c.tail (by decide) (by omega),zadd] at h
  induction i with
  | zero => simpa using h.1
  | succ i ih =>
    have a := zzero (fun j _ => (abs_add_le ..).trans_lt ((add_le_add
      (field_bound d 83 z j) (field_bound d 83 z (j+1))).trans_lt (by norm_num : (2:ℤ)^83+2^83 < 2^256)))
      h.2 (by omega : i < d-1)
    rw [pow_succ,mul_right_comm,←ih (by omega)]
    omega

lemma data_shape {D : Data} (e : dataBounds D = true) : Shape D := by
  apply of_legal;exact e

lemma code_null (d b : ℕ) (i : ℕ) (h : i < d) (v : b ≤ 111) :
    field d b 0 i = 0 := by
  have a : (0:ℤ) = zword 256 d (fun _ => 0) := by simp [zword]
  change signedLane 256 b (offsetWord 256 d b 0) i = _
  rw [a,offset_eq (by decide) (fun _ _ => by simp)]
  have e (j : ℕ) : offsetDigit b (fun _ => 0) j = 2^b := by unfold offsetDigit; rw [zero_add,←Nat.cast_ofNat,←Int.natCast_pow,Int.toNat_natCast]
  rw [signedLane,lane,digit_word (by decide : 1 < (2:ℕ)^256)
    (fun j _ => by rw [e]; exact pow_lt_pow_right₀ (by decide) (by omega)) h,e,
    Nat.mod_eq_of_lt (pow_lt_pow_right₀ (by decide) (Nat.lt_succ_self b))]
  simp [zword]

lemma zero_word (d : ℕ) : (0:ℤ) = zword 256 d (fun _ => 0) := by simp [zword]

lemma Code.exact {a : ℕ} (w : a < 256) (l : ∀ j < d, |f j| + 2^a < 2^256)
    (e : z = zword 256 d f) (v : limit d a z = true) (m : i < d) : |f i| ≤ 2^a := by
  rw [e] at v
  exact Code.bound w l v m

end
end SphericalDesigns.Dense
