import SphericalDesigns.Forcing.Budget
namespace SphericalDesigns.Construction.Forcing
open Finset Projector Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

def exactRow (L n : ℕ) (u s : Bool) (j k : ℕ) (x : ℕ → ℝ) :=
  ∑ d ∈ range j, localCoeff L n u k s ((j:ℤ)-128-d) * x d

def exactSum (L n : ℕ) (u s : Bool) (j : ℕ) (x : ℕ → ℕ → ℝ) :=
  ∑ k ∈ range 18, exactRow L n u s j k (x k)
def approx (T : Bank) (s : Bool) (j : ℕ) (x : ℕ → ℕ → ℝ) :=
  ∑ k ∈ range 18, act T s j k (x k)

variable {L n p j : ℕ} {i : Fin 26} {T : Bank} {W : Limits} {s : Bool}
  {x : ℕ → ℕ → ℝ} {l r a b : ℝ}

lemma price_row (h : Accuracy L n T) (w : Reflected T) (u s : Bool) {k : ℕ}
    (hk : k < 18) (hj : j < 256) (v : Within W l r a b x) :
    |10^20*exactRow L n u s j k (x k) - 10^9*act T s j k (x k)| ≤
      r*(err T W s k j:ℝ) := by
  have e : range j ⊆ range 256 := range_mono hj.le
  have t : act T s j k (x k) = ∑ d ∈ range j, (Projector.channel T k s (255-j) d:ℝ)*x k d := by
    refine (sum_subset e ?_).symm
    intro d hd t
    rw [mem_range] at hd t
    by_cases q : d=j
    · subst d
      simp [Projector.channel,padded,ringEntry]
    · rw [Projector.channel,padded,if_neg (by omega),Int.cast_zero,zero_mul]
  have y : err T W s k j = ∑ d ∈ range j, envelope W k d *
      padded 256 (noiseEntry (T (family k) s).d) d j := by
    unfold err conv
    refine (sum_subset e ?_).symm
    intro d hd z
    rw [mem_range] at hd z
    by_cases q : d=j
    · subst d;simp [padded,noiseEntry]
    · rw [padded,if_neg (by omega),mul_zero]
  rw [exactRow,t,y,Int.cast_sum,mul_sum,mul_sum,mul_sum,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans (sum_le_sum ?_)
  intro d hd
  have z := mem_range.mp hd
  convert error_factor h w u s hk hj z (max_src v hk (z.trans hj)) using 2
  ring

theorem price_sum (h : Accuracy L n T) (w : Reflected T) (u s : Bool)
    (hj : j < 256) (v : Within W l r a b x) :
    |10^20*exactSum L n u s j x - 10^9*approx T s j x| ≤ r*getErr T W s j := by
  rw [exactSum,approx,getErr_eq _ _ _ hj,errors,Int.cast_sum,mul_sum,mul_sum,mul_sum,
    ←sum_sub_distrib]
  exact (abs_sum_le_sum_abs ..).trans (sum_le_sum fun _ e => price_row h w u s (mem_range.mp e) hj v)

def localValue (L n : ℕ) (u s : Bool) (j : ℕ) (x : ℕ → ℕ → ℝ) (l h : ℝ) :=
  l*initial L n s j + l*Multipliers.c L n none s ((j:ℤ)-128) +
    h*Multipliers.c L n (some .pulse) s ((j:ℤ)-128) + exactSum L n u s j x

def remainder (T : Bank) (s : Bool) (j : ℕ) (x : ℕ → ℕ → ℝ) (h y : ℝ) :=
  y - (pulse T s j*h + approx T s j x)/10^11

lemma remainder_eq (T : Bank) (s : Bool) (j : ℕ) (x : ℕ → ℕ → ℝ) (h y : ℝ) :
    10^11*y = 10^11*remainder T s j x h y + pulse T s j*h + approx T s j x := by
  unfold remainder;ring

lemma one_direct (h : Accuracy L n T) (m : Family) (s : Bool) (hj : j < 256)
    {z C : ℝ} (b : |z| ≤ r*C) :
    |z*(10^11*Multipliers.c L n m s ((j:ℤ)-128)-raw (T m s).w j)| ≤
        r*C*(raw (T m s).d j:ℝ) := by
  have p := accurate_scaled h m s (l:=(j:ℤ)-128) (by rw [abs_le];omega)
  rw [sub_add_cancel,Int.toNat_natCast] at p
  rw [abs_mul]
  exact mul_le_mul b p (abs_nonneg _) ((abs_nonneg _).trans b)

theorem body_in (g : Counts.Grid L n i) (big : 1000 ≤ L)
    (h : Accuracy L n T) (w : Reflected T) (P : Pitch i p) (H : Covered T W p)
    (u s : Bool) (hj : j < 256) (v : Within W l r a b x)
    {z y : ℝ} (hz : |z| ≤ r*860)
    (hy : |y - localValue L n u s j x l z| ≤ r*(3/10^5)) :
    Near l r (readNum (W.body s).mid j) (readNum (W.body s).rad j)
      (remainder T s j x z y) := by
  apply covers_correct P g big hj H v.1
  have o := one_direct h none s hj (show |l| ≤ r*1 by rw [mul_one];exact v.1)
  have m := one_direct h (some .pulse) s hj hz
  have q := price_sum h w u s hj v
  unfold localValue at hy
  rw [abs_le] at o m q hy
  rw [remainder,pulse,drift,price,abs_le]
  push_cast
  constructor <;> linarith only [o.1,o.2,m.1,m.2,q.1,q.2,hy.1,hy.2]

end
end SphericalDesigns.Construction.Forcing
