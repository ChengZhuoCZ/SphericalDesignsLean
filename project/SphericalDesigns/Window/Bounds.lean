import SphericalDesigns.Window.Interior
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
open Projector (Bank family)
open Forcing (axis axis_abs coarse fine Middle)
variable {L n j k : ℕ} {i : Fin 26} {T : Bank} {v : Inputs n} {r l : ℝ} {h : Bool → ℝ}

variable {U : Whole n}

def Estimate (L : ℕ) {n : ℕ} (v : Inputs n) (U : Whole n) (l r : ℝ) (h : Bool → ℝ) :=
  ∀ s a, |U s a - tips L n l h s a - signal L v s a| ≤ r*(4/10^7)
def localOutput (L : ℕ) {n : ℕ} (U : Whole n) (l : ℝ) (u s : Bool) (j : ℕ) :=
  axis u s * U s (point n u ((j:ℤ)-128)) + l * Forcing.initial L n s j

theorem polar (g : Grid L n i) (hn : 528 ≤ n) (hl : |l| ≤ r) (hh : Amp h r)
    (hv : Coarse v r) (E : Estimate L v U l r h) (u s : Bool) (hj : j < 256) :
    |localOutput L U l u s j -
      Forcing.localValue L n u s j (localInput v u) l (h u)| ≤ r*(3/10^5) := by
  let x := (j:ℤ)-128
  have hr := (abs_nonneg _).trans hl
  have p := close_tips g hn hl hh u s (x:=x) (by unfold x;rw [abs_le];omega)
  have q := near g hn hv hr u s hj
  have w := E s (point n u x)
  rw [←one_mul |U _ _ - _ - _|,←axis_abs u s,←abs_mul] at w
  unfold localOutput Forcing.localValue
  unfold model x at *
  rw [abs_le] at p q w ⊢
  constructor <;> linarith only [p.1,p.2,q.1,q.2,w.1,w.2,hr]

lemma by_parts (E : Estimate L v U l r h) (s : Bool) (a : Cycle n) :
    |U s a| ≤ |tips L n l h s a| + |signal L v s a| + r*(4/10^7) := by
  have e := abs_le.mp (E s a)
  have x := abs_le.mp (le_refl |tips L n l h s a|)
  have y := abs_le.mp (le_refl |signal L v s a|)
  rw [abs_le];constructor <;> linarith only [e.1,e.2,x.1,x.2,y.1,y.2]

theorem remote (g : Grid L n i) (hn : 528 ≤ n) (hl : |l| ≤ r) (hh : Amp h r)
    (hv : Coarse v r) (E : Estimate L v U l r h) (s : Bool)
    (p : Fin (n+1)) (hp : 128 ≤ p.val) (hu : p.val+128 ≤ n) :
    |U s (neg p)| ≤ r*(7/10^4) := by
  have hr := (abs_nonneg _).trans hl
  have q := everywhere g hv hr s (neg p)
  rw [void p hp hu,sub_zero] at q
  have z := far_tips g hl hh s (a:=neg p) (by
    rw [neg_eq]
    exact far_int hn (by rw [abs_le];omega) (by rw [le_abs];omega)) (by
    rw [mirror_ext]
    exact far_int hn (by rw [abs_le];omega) (by rw [le_abs];omega))
  refine (by_parts E s (neg p)).trans ?_
  linarith only [z,q,hr]

theorem transfer (g : Grid L n i) (hn : 528 ≤ n) (A : Accuracy L n T) (H : Middle T)
    (hl : |l| ≤ r) (hh : Amp h r) (hv : Coarse v r) (E : Estimate L v U l r h) (s : Bool)
    (p : Fin (n+1)) (hp : 64 ≤ p.val) (hu : p.val+64 < n) :
    |U s (neg p)| ≤ r*(1/100) := by
  have hr := (abs_nonneg _).trans hl
  have q := short_estimate g A H hv hr (ext_short p hp hu) s
  norm_num [Forcing.cap] at q
  have z : |tips L n l h s (neg p)| ≤ r*(6/1000) := by
    rw [decomp,mirror_ext,neg_eq]
    refine (abs_add_le ..).trans ?_
    rw [abs_mul,axis_abs,one_mul]
    linarith only [medium g hn H A hl (hh false) s p.val hp (by omega),
      medium g hn H A hl (hh true) s (n-p.val) (by omega) (by omega)]
  refine (by_parts E s (neg p)).trans ?_
  linarith only [z,q,hr]

lemma mirror_physical (j : Fin n) :
    mirror n j.val = (((n-1-j.val:ℕ):ℤ):Cycle n) := by
  have hj := j.isLt
  rw [Nat.cast_sub (by omega),Nat.cast_sub (by omega)]
  push_cast;rfl

theorem physical (g : Grid L n i) (hn : 528 ≤ n) (A : Accuracy L n T) (H : Middle T)
    (hl : |l| ≤ r) (hh : Amp h r) (hv : Coarse v r) (f : Fine v r)
    (E : Estimate L v U l r h) (s : Bool)
    (j : Fin n) (hp : 128 ≤ j.val) (hu : j.val+128 < n) :
    |U s j.val| ≤ r*(if s then 61/10 else 181/10) := by
  have hr := (abs_nonneg _).trans hl
  have q := short_estimate g A H hv hr (phys_short f hr j hp hu) s
  have z := far_tips g hl hh s (a:=j.val) (by
    rw [←Int.cast_natCast (R:=Cycle n) j.val]
    exact far_int hn (by rw [abs_le];omega) (by rw [le_abs];omega)) (by
    rw [mirror_physical]
    exact far_int hn (by rw [abs_le];omega) (by rw [le_abs];omega))
  refine (by_parts E s j.val).trans ?_
  cases s <;> norm_num [Forcing.cap] at q ⊢ <;> linarith only [q,z,hr]

end
end SphericalDesigns.Construction.Window
