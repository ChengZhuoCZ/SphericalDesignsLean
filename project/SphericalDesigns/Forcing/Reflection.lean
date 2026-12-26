import SphericalDesigns.Forcing.Sources
import SphericalDesigns.Multipliers.Proof
import SphericalDesigns.Projector.Action

/-! The origin of the mass prefix is shifted by one and that of the
exterior transfer by minus one on reversal. No symmetry of the rounded
approximation is assumed. -/
namespace SphericalDesigns.Construction.Forcing
open Finset Projector Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

def shift (k : ℕ) : ℤ := if k = 0 then 1 else if 16 ≤ k then -1 else 0
def axis (u s : Bool) : ℝ := if u && s then -1 else 1
def expIndex (k : ℕ) : ℕ := if k=0 then 1 else k
def srcSign (u : Bool) (k : ℕ) : ℝ := sign u (expIndex k)
def orient (k : ℕ) (s : Bool) : ℤ := (if s then -1 else 1)*(-1)^expIndex k
def reflected (k : ℕ) (j : ℕ) := (256+shift k-(j:ℤ)).toNat

def flip_ok (T : Bank) (k : ℕ) (s : Bool) (j : ℕ) :=
  let r := reflected k j
  let l := T (family k) s
  |orient k s*raw l.w r - raw l.w j| + raw l.d r ≤ raw l.d j+3
instance (T : Bank) (k : ℕ) (s : Bool) (j : ℕ) : Decidable (flip_ok T k s j) :=
  by unfold flip_ok; dsimp only;infer_instance

def Reflected (T : Bank) := ∀ k : Fin 18, ∀ s, ∀ j : Fin 255, flip_ok T k.val s (j.val+1)
instance (T : Bank) : Decidable (Reflected T) := by unfold Reflected;infer_instance

lemma axis_abs (u s : Bool) : |axis u s|=1 := by cases u <;> cases s <;> norm_num [axis]
lemma src_abs (u : Bool) (k : ℕ) : |srcSign u k| = 1 := sign_abs _ _
lemma src_sq (u : Bool) (k : ℕ) : srcSign u k * srcSign u k = 1 := by
  rw [←sq,←sq_abs,src_abs,one_pow]
lemma src_ext (u s : Bool) : srcSign u (col s) = axis u s := by
  cases u <;> cases s <;> norm_num [srcSign,col,sign,expIndex,axis]
lemma orient_eq (k : ℕ) (s : Bool) : (orient k s:ℝ) = axis true s * srcSign true k := by
  cases s <;> simp [orient,axis,srcSign,sign]

def index (u : Bool) (k : ℕ) (l : ℤ) := if u then shift k-l else l
def localCoeff (L n : ℕ) (u : Bool) (k : ℕ) (s : Bool) (l : ℤ) :=
  axis u s*srcSign u k*Multipliers.c L n (family k) s (index u k l)

variable {L n k j : ℕ} {T : Bank} {l : ℤ}

lemma shift_range (k : ℕ) : -1 ≤ shift k ∧ shift k ≤ 1 := by
  unfold shift;split_ifs <;> norm_num

lemma accurate_scaled (h : Accuracy L n T) (m : Family) (s : Bool) (hl : |l| ≤ 128) :
    |10^11*Multipliers.c L n m s l - raw (T m s).w (l+128).toNat| ≤
      (raw (T m s).d (l+128).toNat:ℝ) := by
  have z := h m s l hl
  rw [Line.center, Line.rad, abs_le] at z
  rw [abs_le]; constructor <;> linarith only [z.1,z.2]

theorem coefficient (h : Accuracy L n T) (a : Reflected T)
    (u s : Bool) (hk : k < 18) (hl : |l| ≤ 127) :
    let r := (l+128).toNat
    let w := T (family k) s
    |10^11*localCoeff L n u k s l - raw w.w r| ≤ (raw w.d r:ℝ)+3 := by
  intro r w
  cases u
  · simpa only [localCoeff,index,axis,srcSign,sign,Bool.false_and,Bool.false_eq_true,if_false,one_mul]
      using (accurate_scaled h (family k) s (hl.trans (by decide))).trans (le_add_of_nonneg_right
        (show (0:ℝ) ≤ 3 by norm_num))
  have sr := shift_range k
  rw [abs_le] at hl
  let t := (shift k-l+128).toNat
  have f := a ⟨k,hk⟩ s ⟨r-1,by unfold r;omega⟩
  dsimp only [flip_ok] at f
  rw [show r-1+1=r by unfold r;omega,show reflected k r = t by unfold reflected r t;omega] at f
  have q : |(orient k s:ℝ)*raw w.w t - raw w.w r| + raw w.d t ≤ (raw w.d r:ℝ)+3 :=
    by exact_mod_cast f
  have g : |10^11*Multipliers.c L n (family k) s (shift k-l) - raw w.w t| ≤ (raw w.d t:ℝ) :=
    accurate_scaled h _ _ (by rw [abs_le];omega)
  have m : |(orient k s:ℝ)| = 1 := by rw [orient_eq,abs_mul,axis_abs,src_abs,one_mul]
  unfold localCoeff index
  rw [if_pos rfl,←orient_eq,show ∀ x : ℝ, 10^11*((orient k s:ℝ)*x)-raw w.w r =
    ((orient k s:ℝ)*raw w.w t-raw w.w r)+(orient k s:ℝ)*(10^11*x-raw w.w t) by intros;ring]
  refine (abs_add_le ..).trans (le_trans ?_ q)
  rw [abs_mul (orient k s:ℝ),m,one_mul]
  exact add_le_add le_rfl g

end
end SphericalDesigns.Construction.Forcing
