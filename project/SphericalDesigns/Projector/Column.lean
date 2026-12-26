import SphericalDesigns.Projector.Kernels

/-! Combination of the impulse responses and the exterior identities.
The right-hand side for the auxiliary pulse has its own scalar term. -/
namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

def change (q : Row) (g : Goal) (k j : ℕ) :=
  if 16 ≤ k then adjust q g (decide (k=17)) j else 0
def changeWord (q : Row) (g : Goal) (k : ℕ) :=
  if 16 ≤ k then adjustWord q g (decide (k=17)) else 0

def coef (q : Row) (g : Goal) (T : Bank) (k v : ℕ) :=
  influence q g T k true v + influence q g T k false v + 10^11*change q g k (255-v)
def coefWord (q : Row) (g : Goal) (T : Bank) (k : ℕ) :=
  actionWord q g T k true + actionWord q g T k false + 10^11*changeWord q g k

variable {q : Row} (g : Goal) (T : Bank) (k : ℕ)

lemma change_eq (q : Row) :
    changeWord q g k = zword 160 256 (fun v => change q g k (255-v)) := by
  unfold changeWord change
  split
  · exact adjust_eq ..
  · simp [zword]

theorem coef_eq (h : Safe q) :
    coefWord q g T k = zword 160 256 (coef q g T k) := by
  rw [coefWord,action_eq _ _ _ _ h,action_eq _ _ _ _ h,change_eq,zadd,zsmul,zadd]
  rfl

theorem coef_lt (h : Safe q) (i : ℕ) : |coef q g T k i| < 2^115 := by
  have a := inf_bound g T k true h i
  have b := inf_bound g T k false h i
  have c : |change q g k (255-i)| ≤ 2^49 := by
    rw [change];split
    · exact adjust_bound ..
    · norm_num
  unfold coef
  apply (abs_add_le ..).trans_lt
  rw [abs_mul]
  refine (add_le_add ((abs_add_le ..).trans (add_le_add a b))
    (mul_le_mul_of_nonneg_left c (abs_nonneg _))).trans_lt ?_
  norm_num

def readNum (X : ℕ) := signedLane 160 35 X
def bundle (X : ℕ) := collect 160 256 35 0 X
def sumProd (x : ℤ) (Y : ℕ) := scalarProd 160 256 159 x (bundle Y)
def sumMag (x : ℤ) (Y : ℕ) := sumProd (absWord 160 256 115 x) Y

lemma product_eq {f : ℕ → ℤ} (hf : ∀ i, |f i| < 2^115) (Y : ℕ) :
    sumProd (zword 160 256 f) Y = ∑ v ∈ range 256, f v * readNum Y (255-v) := by
  rw [sumProd,bundle,collect_eq (by decide : 35+1 ≤ 160)]
  exact scalar_eq (b:=159) (a:=115) (c:=35) (by decide) (by norm_num)
    (fun i _ => (hf i).le) (fun i _ => signedLane_bound ..) (by decide)

lemma mag_eq {f : ℕ → ℤ} (hf : ∀ i, |f i| < 2^115) (Y : ℕ) :
    sumMag (zword 160 256 f) Y = ∑ v ∈ range 256, |f v| * readNum Y (255-v) := by
  rw [sumMag,absWord_eq (by decide : 115+1 ≤ 160) (fun i _ => hf i)]
  exact product_eq (fun i => by rw [abs_abs];exact hf i) _

def pulseWord (q : Row) (g : Goal) (T : Bank) (s : Bool) :=
  scalarProd 160 256 114 (vectorWord q g s) (collect 160 256 56 0 (T (some .pulse) s).w)
def pulseTerm (q : Row) (g : Goal) (T : Bank) :=
  pulseWord q g T true + pulseWord q g T false +
  (match g with | .pulse => 10^21 | _ => 0)

lemma pulse_eq (h : Safe q) (s : Bool) :
    pulseWord q g T s =
      ∑ v ∈ range 256, vec q g s v * raw (T (some .pulse) s).w (255-v) := by
  rw [pulseWord,vector_eq,collect_eq (by decide : 56+1 ≤ 160)]
  exact scalar_eq (b:=114) (a:=49) (c:=56) (by decide) (by norm_num)
    (fun i _ => (vec_lt h g s i).le) (fun i _ => signedLane_bound ..) (by decide)

end SphericalDesigns.Construction.Projector
