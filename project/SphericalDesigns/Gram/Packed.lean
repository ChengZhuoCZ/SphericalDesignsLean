import SphericalDesigns.Gram.Sample
import SphericalDesigns.VerifiedDot.Down

/-! Compute entire parity rows of the sampling matrix with a single
integer formula for the rounding at the end. -/
namespace SphericalDesigns.Construction.Gram
open SphericalDesigns.VerifiedDot Moments
set_option maxHeartbeats 2100000
set_option maxRecDepth 24000
set_option exponentiation.threshold 1800

def yp (n s d : ℕ) (G : Jets) (e : Bool) (p : ℕ) : ℤ :=
  if e then 10^9 * slice n (G p) s else
    (10^9*((p:ℤ)+1))*slice n (G p) s + argNum d * slice n (G (p+1)) s

def rawP (n s d : ℕ) (G : Jets) (e : Bool) (p : ℕ) :=
  if p < 15 then 10^60*yp n s d G e p else
    accum (fun k => g d (p == 16) k * yp n s d G e k) 15

def sampleP (n s d : ℕ) (G : Jets) (e : Bool) (p : ℕ) :=
  down 768 n 190 570 (reducer * rawP n s d G e p)

variable {d p : ℕ}

lemma accum_word (K n t : ℕ) (f : ℕ → ℕ → ℤ) :
    accum (fun k => zword K n (f k)) t =
      zword K n (fun j => accum (fun k => f k j) t) := by
  induction t with
  | zero => simp [accum,zword]
  | succ t ih => rw [accum,ih,zadd];rfl

lemma yp_eq (n s d : ℕ) (G : Jets) (e : Bool) (p : ℕ) :
    yp n s d G e p = zword 768 n (fun j => y d G e p (col s j)) := by
  unfold yp
  split
  · next h => rw [slice_eq,zsmul];simp only [y,if_pos h]
  · next h => rw [slice_eq,slice_eq,zsmul,zsmul,zadd];simp only [y,if_neg h]

lemma rawP_eq (n s d : ℕ) (G : Jets) (e : Bool) (p : ℕ) :
    rawP n s d G e p = zword 768 n (fun j => raw d G e p (col s j)) := by
  by_cases h : p < 15
  · simp only [rawP,raw,if_pos h,yp_eq,zsmul]
  · simp only [rawP,raw,if_neg h,yp_eq,zsmul]
    exact accum_word 768 n 15 (fun k j => g d (p == 16) k*y d G e k (col s j))

theorem sampleP_eq (n s : ℕ) (hd : d < 304) (G : Jets) (e : Bool) (u : p < 17) :
    sampleP n s d G e p = zword 768 n (fun j => sample d G e p (col s j)) := by
  rw [sampleP,rawP_eq,zsmul,down_eq (K:=768) (d:=570) (p:=190) (by decide)
    (fun j _ => fit (raw_bound hd G e u (col s j)))]
  rfl

def stored (X j : ℕ) := signedLane 384 180 X j
def segment (n s X : ℕ) := collect 768 n 180 0 (X >>> (384*s))

lemma stored_bound (X j : ℕ) : |stored X j| ≤ 2^180 := signedLane_bound ..

lemma segment_field (s X j : ℕ) :
    signedLane 768 180 (X >>> (384*s)) j = stored X (col s j) := by
  have e : lane 768 181 (X >>> (384*s)) j = lane 384 181 X (col s j) := by
    unfold lane digit col
    rw [Nat.mod_mod_of_dvd _ (pow_dvd_pow (2:ℕ) (by decide : 181 ≤ 768)),
      Nat.mod_mod_of_dvd _ (pow_dvd_pow (2:ℕ) (by decide : 181 ≤ 384)),
      Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,←pow_mul,←pow_add,←pow_mul]
    rw [show 384*s+768*j = 384*(s+2*j) by ring]
  exact congrArg (fun v : ℕ => (v:ℤ)-2^180) e

theorem segment_eq (n s X : ℕ) : segment n s X = zword 768 n (fun j => stored X (col s j)) := by
  simp only [segment,collect_eq (by decide : 180+1 ≤ 768),add_zero,segment_field]

def sampleTest (d : ℕ) (G : Jets) (e : Bool) (p X : ℕ) : Prop :=
  sampleP 1081 0 d G e p = segment 1081 0 X ∧ sampleP 1080 1 d G e p = segment 1080 1 X

instance (d : ℕ) (G : Jets) (e : Bool) (p X : ℕ) : Decidable (sampleTest d G e p X) := by
  unfold sampleTest;infer_instance

lemma sample_small (hd : d < 304) (G : Jets) (e : Bool) (hp : p < 17) (i : ℕ) :
    |sample d G e p i| ≤ 2^190 := by
  have v := fit (raw_bound hd G e hp i)
  rw [abs_lt] at v
  unfold sample
  rw [abs_le]
  norm_num at v ⊢
  omega

theorem sampleTest_spec {G : Jets} {e : Bool} {X i : ℕ} (hd : d < 304) (hp : p < 17)
    (h : sampleTest d G e p X) (hi : i ≤ 2160) : stored X i = sample d G e p i := by
  have a {n s j : ℕ} (l : j < n) (v : sampleP n s d G e p = segment n s X) :
      stored X (col s j) = sample d G e p (col s j) := by
    rw [sampleP_eq n s hd G e hp,segment_eq,←sub_eq_zero,zsub] at v
    refine (sub_eq_zero.mp (zzero (K:=768) (n:=n) (i:=j)
      (f:=fun k => sample d G e p (col s k) - stored X (col s k)) ?_ v l)).symm
    intro k _
    exact (subb (sample_small hd G e hp _) (stored_bound ..)).trans_lt (by norm_num)
  rcases Nat.mod_two_eq_zero_or_one i with q|q
  · rw [show i = col 0 (i/2) by unfold col;omega]
    exact a (by omega) h.1
  · rw [show i = col 1 (i/2) by unfold col;omega]
    exact a (by omega) h.2

end SphericalDesigns.Construction.Gram
