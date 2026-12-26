import SphericalDesigns.Deficit.Tail
import SphericalDesigns.LatitudeGridCells

/-! Integer enclosures of the two divided-difference sums. The step
uses t² ∈ [0,1/4000000], independently of the period. -/
namespace SphericalDesigns.Construction.Deficit
open Real Finset BoxFFT SphereCert.Support
open PolarSinc (pc)
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 32768

def t2 : ZBox := ⟨0,25000000000000⟩
def zero : ZBox := ⟨0,0⟩
def one : ZBox := ⟨B,B⟩

def recur (z : ZBox) (a : ZBox × ZBox) : ZBox × ZBox :=
  (plusB (mulOut B z a.1) (mulOut B t2 a.2),plusB a.1 (mulOut B z a.2))

def scan (z : ZBox) : ℕ → (ZBox × ZBox) × ZBox × ZBox
  | 0 => ((one,zero),zero,zero)
  | k+1 =>
    let p := scan z k
    let a := recur z p.1
    (recur z a, plusB p.2.1 (mulOut B (rq (pc k)) p.1.1),
                 plusB p.2.2 (mulOut B (rq (pc (k+1))) a.2))

variable {z t : ℝ} {c : ZBox}
lemma recur_holds (hc : c.Holds B z) (hp : 0 < t) (hu : t ≤ 1/2000)
    {k : ℕ} {a : ZBox × ZBox} (h : a.1.Holds B (avg z t k) ∧ a.2.Holds B (slope z t k)) :
    (recur c a).1.Holds B (avg z t (k+1)) ∧ (recur c a).2.Holds B (slope z t (k+1)) := by
  have f : t2.Holds B (t^2) := by
    norm_num [ZBox.Holds,t2,B,precision]
    constructor
    · positivity
    · linarith only [pow_le_pow_left₀ hp.le hu 2]
  rw [avg_succ z t hp,slope_succ z t hp]
  exact ⟨plusB_sound (mulOut_sound bpos hc h.1) (mulOut_sound bpos f h.2),
    plusB_sound h.1 (mulOut_sound bpos hc h.2)⟩

lemma scan_holds (hc : c.Holds B z) (hp : 0 < t) (hu : t ≤ 1/2000) (n : ℕ) :
    let a := scan c n
    (a.1.1.Holds B (avg z t (2*n)) ∧ a.1.2.Holds B (slope z t (2*n))) ∧
    a.2.1.Holds B (∑ k ∈ range n, (pc k:ℝ)*avg z t (2*k)) ∧
    a.2.2.Holds B (∑ k ∈ range n, (pc (k+1):ℝ)*slope z t (2*k+1)) := by
  induction n with
  | zero => simp [scan,avg_zero,slope_zero,one,zero,ZBox.Holds]
  | succ k ih =>
    have b := recur_holds hc hp hu ih.1
    have a := recur_holds hc hp hu b
    rw [scan, Nat.mul_succ, sum_range_succ,sum_range_succ]
    exact ⟨a,plusB_sound ih.2.1 (mulOut_sound bpos (rq_sound _) ih.1.1),
      plusB_sound ih.2.2 (mulOut_sound bpos (rq_sound _) b.2)⟩

def pad (b : ZBox) (d : ℤ) : ZBox := ⟨b.lo-d,b.hi+d⟩
lemma pad_holds {d : ℤ} {y : ℝ} (u : c.Holds B z) (h : |y-z| *(B:ℝ) ≤ d) :
    (pad c d).Holds B y := by
  have b : 0 < (B:ℝ) := by exact_mod_cast bpos
  have f := mul_le_mul_of_nonneg_right (le_abs_self (y-z)) b.le
  have g := mul_le_mul_of_nonneg_right (neg_le_abs (y-z)) b.le
  simp only [pad,ZBox.Holds,Int.cast_add,Int.cast_sub]
  constructor <;> linarith only [u.1,u.2,h,f,g]

def values (c : ZBox) : ZBox × ZBox :=
  let v := (scan c 32).2
  (pad v.1 1000000000,pad v.2 1000000000)

theorem valid (hc : c.Holds B z) (hp : 0 < t) (hu : t ≤ 1/2000)
    (p : |z+t| ≤ 3/5) (m : |z-t| ≤ 3/5) :
    (values c).1.Holds B (R z t) ∧ (values c).2.Holds B (P z t) := by
  have q := scan_holds hc hp hu 32
  refine ⟨pad_holds q.2.1 ?_,pad_holds q.2.2 ?_⟩
  · change |R z t-rPart z t| *(B:ℝ) ≤ _
    norm_num [B,precision];linarith only [r_close p m]
  · change |P z t-pPart z t| *(B:ℝ) ≤ _
    norm_num [B,precision];linarith only [p_close p m hp]

end
end SphericalDesigns.Construction.Deficit
