import SphericalDesigns.Window.Poles
namespace SphericalDesigns.Construction.Window
open Finset Counts Bridge Multipliers Latitude.Kernel
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

open Forcing (axis axis_abs)
def tips (L n : ℕ) (l : ℝ) (h : Bool → ℝ) := l • both L n + nulls L n h
def Amp (h : Bool → ℝ) (r : ℝ) := ∀ u, |h u| ≤ r*860
variable {L n j : ℕ} {i : Fin 26} {r l : ℝ} {h : Bool → ℝ}
  {T : Projector.Bank}

lemma point_eq (n : ℕ) (x : ℤ) : point n true x = mirror n (x:Cycle n) := by
  change (((n:ℤ)-1-x:ℤ):Cycle n) = (n:Cycle n)-1-x
  push_cast;rfl

lemma decomp (s : Bool) (a : Cycle n) :
    tips L n l h s a = start L n s a l (h false) +
      axis true s*start L n s (mirror n a) l (h true) := by
  cases s <;> simp only [tips,both,start,nulls,Bridge.flip,axis,LinearMap.coe_mk,AddHom.coe_mk,
    Pi.smul_apply,Pi.add_apply,smul_eq_mul,Bool.true_and,if_true,Bool.false_eq_true,if_false]
    <;> ring

theorem close_tips (g : Grid L n i) (hn : 528 ≤ n)
    (hl : |l| ≤ r) (hh : Amp h r) (u s : Bool) {x : ℤ} (hx : |x| ≤ 128) :
    |axis u s*tips L n l h s (point n u x) - model L n s x l (h u)| ≤
      r*(2/10^8) := by
  have far : Distant n (mirror n (x:Cycle n)) 380 := by
    intro a ha he
    have e : (n:ℤ)-1-x=a := by
      apply no_wrap (n:=n)
      · rw [abs_le] at ha hx;rw [abs_lt];omega
      · rw [←point_eq] at he; exact he
    rw [abs_le] at ha hx;omega
  have q := small_start g s x hx hl (hh u)
  have z := far_start g s (by decide : 124 ≤ 380) far hl (hh (!u))
  have c := mul_le_mul_of_nonneg_left rate_close ((abs_nonneg _).trans hl)
  have t : axis u s*tips L n l h s (point n u x) - model L n s x l (h u) =
      start L n s x l (h u) - model L n s x l (h u) +
      axis true s*start L n s (mirror n x) l (h (!u)) := by
    cases u
    · change axis false s*tips L n l h s (x:Cycle n) - _ = _
      rw [decomp]
      simp only [axis,Bool.false_and,Bool.false_eq_true,if_false,Bool.not_false]; ring
    · rw [point_eq,decomp,mirror_twice]
      cases s <;> simp [axis] <;> ring
  rw [t]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,axis_abs,one_mul]
  linarith only [q,z,c]

lemma far_int (hn : 528 ≤ n) {x : ℤ} (a : |x| ≤ (n:ℤ)+1) (b : 128 ≤ |x|) :
    Distant n (x:Cycle n) 127 := by
  intro l p h
  have e := no_wrap (n:=n) (a:=x) (b:=l) (by
    rw [abs_le] at a p;rw [abs_lt];omega) h
  rw [e] at b;omega

theorem far_tips (g : Grid L n i) (hl : |l| ≤ r) (hh : Amp h r)
    (s : Bool) {a : Cycle n} (u : Distant n a 127) (w : Distant n (mirror n a) 127) :
    |tips L n l h s a| ≤ r*(6/10^4) := by
  rw [decomp]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,axis_abs,one_mul]
  have z := mul_le_mul_of_nonneg_left rate_far ((abs_nonneg _).trans hl)
  linarith only [z,far_start g s (by decide : 124 ≤ 127) u hl (hh false),
    far_start g s (by decide : 124 ≤ 127) w hl (hh true)]

lemma mirror_ext (p : Fin (n+1)) :
    mirror n (neg p) = ((-((n-p.val:ℕ):ℤ)-1:ℤ):Cycle n) := by
  have h : 2*(n:Cycle n)+1 = 0 := by
    have z := ZMod.natCast_self (2*n+1)
    push_cast at z
    exact z
  rw [neg_eq,Nat.cast_sub (by omega)]
  change (n:Cycle n)-1- _ = _
  push_cast;linear_combination h

lemma medium (g : Grid L n i) (hn : 528 ≤ n) (H : Forcing.Middle T)
    (A : Accuracy L n T) (hl : |l| ≤ r) {z : ℝ} (hz : |z| ≤ r*860)
    (s : Bool) (p : ℕ) (hp : 64 ≤ p) (he : p ≤ n) :
    |start L n s ((-(p:ℤ)-1:ℤ):Cycle n) l z| ≤ r*(3/1000) := by
  have hr := (abs_nonneg _).trans hl
  by_cases v : 127 ≤ p
  · have d := far_int (x:=-(p:ℤ)-1) hn (by rw [abs_le];omega) (by rw [le_abs];omega)
    exact (far_start g s (by decide : 124 ≤ 127) d hl hz).trans
      (mul_le_mul_of_nonneg_left (rate_far.trans (by norm_num)) hr)
  let x := -(p:ℤ)-1
  have hx : |x| ≤ 128 := by unfold x;rw [abs_le];omega
  have b := H.2 s ⟨(x+128).toNat,by unfold x;omega⟩
  dsimp only at b
  have f := Forcing.size_ok A none s hx
  have w := Forcing.size_ok A (some .pulse) s hx
  have b' : (Forcing.size T none s (x+128).toNat:ℝ) +
      860*Forcing.size T (some .pulse) s (x+128).toNat ≤ 2*10^8 := by exact_mod_cast b
  have t : |model L n s x l z| ≤ r*(2/1000) := by
    refine (pay hl hz (le_refl _) (le_refl _)).trans (mul_le_mul_of_nonneg_left ?_ hr)
    linarith only [f,w,b']
  have u := small_start g s x hx hl hz
  have a := mul_le_mul_of_nonneg_left rate_close hr
  change |start L n s (x:Cycle n) l z| ≤ _
  rw [abs_le] at t u ⊢
  constructor <;> linarith only [t.1,t.2,u.1,u.2,a,hr]

end
end SphericalDesigns.Construction.Window
