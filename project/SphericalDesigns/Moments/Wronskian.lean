import SphericalDesigns.Moments.Sizes

/-! A simultaneous cross-multiplied Wronskian test for an entire row. -/
namespace SphericalDesigns.Construction.Moments
open SphericalDesigns.VerifiedDot Enclosure
set_option maxHeartbeats 2000000
set_option exponentiation.threshold 1800

def width (i : ℕ) := (2160-i)/2
def dp (n : ℕ) (t : ℤ) (X s : ℕ) :=
  1000*mulCol n s (slice n X s) - t*slice n X (s+1)
def wp (n : ℕ) (t : ℤ) (X i s : ℕ) :=
  2000*t*(zd t (data X) i*slice n X s - data X i*dp n t X s)
def lp (n : ℕ) (t : ℤ) (X i s : ℕ) :=
  2*t^2*((1000*data X i)*slice n X s + zd t (data X) i*slice n X s +
    data X i*dp n t X s)
def residual (t : ℤ) (X i a : ℕ) :=
  let n := width i
  let S := fields n a 1 + fields n a 0
  ze i*S - mulEigen n (i+1) S - mulOdd n (i+1) (wp n t X i (i+1))

variable {n i j : ℕ} {t : ℤ}

lemma width_le (i : ℕ) : width i ≤ 1080 := by unfold width;omega
lemma width_iff (i j : ℕ) : j < width i ↔ col i j+2 ≤ 2160 := by
  unfold width col;omega

lemma dp_eq (u : n ≤ 1081) (t : ℤ) (X s : ℕ) :
    dp n t X s = zword 768 n (fun j => zd t (data X) (col s j)) := by
  rw [dp,slice_eq,slice_eq,mulCol_eq u _ (fun j _ =>
    (data_bound X (col s j)).trans (by norm_num)),zsmul,zsmul,zsub]
  apply zcongr
  intro j _
  rw [bump,zd]
  ring

lemma wp_eq (u : n ≤ 1081) (t : ℤ) (X i s : ℕ) :
    wp n t X i s = zword 768 n (fun j => zw t (data X) i (col s j)) := by
  rw [wp,slice_eq,dp_eq u,zsmul,zsmul,zsub,zsmul]
  rfl

lemma lp_eq (u : n ≤ 1081) (t : ℤ) (X i s : ℕ) :
    lp n t X i s = zword 768 n (fun j => zlast t (data X) i (col s j)) := by
  rw [lp,slice_eq,dp_eq u,zsmul,zsmul,zsmul,zadd,zadd,zsmul]
  rfl

lemma residual_eq (u : |t| ≤ 2000000) (h : i ≤ 2160) (X a : ℕ) :
    residual t X i a = zword 768 (width i)
      (fun j => zstep t (data X) i (col i j) (rowDigit a j) (rowDigit a (j+1))) := by
  have l : width i ≤ 1081 := (width_le _).trans (by decide)
  have e (j) (p : j < width i) : |zw t (data X) i (col (i+1) j)| ≤ 2^750 := by
    have r := (width_iff ..).mp p
    exact (zw_bound u (by omega) (by rw [bump]; omega) X).trans (by norm_num)
  have y (j) (_ : j < width i) : |rowDigit a (j+1)+rowDigit a (j+0)| ≤ 2^730 :=
    (addb (rowDigit_bound ..) (rowDigit_bound ..)).trans (by norm_num)
  unfold residual
  dsimp only
  rw [fields_eq,fields_eq,zadd,mulEigen_eq l (by omega) y,wp_eq l,mulOdd_eq l _ e,
    zsmul,zsub,zsub]
  apply zcongr
  intro j _
  simp only [bump,add_zero,zstep,Nat.cast_add,Nat.cast_one]
  ring

theorem test_one (u : |t| ≤ 2000000) (h : i ≤ 2160) (X a : ℕ)
    (test : small 768 (width i) 40 (residual t X i a) = true) (l : j < width i) :
    |zstep t (data X) i (col i j) (rowDigit a j) (rowDigit a (j+1))| ≤ 2^40 := by
  rw [residual_eq u h] at test
  refine small_spec (K:=768) (n:=width i) (b:=40) (i:=j) (f:=fun j => zstep t (data X) i (col i j) (rowDigit a j) (rowDigit a (j+1))) (by decide) ?_ test l
  intro k p
  have g := (width_iff ..).mp p
  exact zstep_bound u h (by omega) X (rowDigit_bound ..) (rowDigit_bound ..)

end SphericalDesigns.Construction.Moments
