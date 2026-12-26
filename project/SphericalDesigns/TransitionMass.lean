import SphericalDesigns.TransitionParameters
import SphericalDesigns.Interval.AnalyticToCells
import Mathlib.Analysis.Complex.Trigonometric
namespace SphericalDesigns.Construction.Transition.Mass
open SphereCert.Support Real
/-- Decimal integer scale; directed operations work for every positive scale. -/
def S : ℤ:=10^12
private theorem sp:0<S:=by decide
def piBox : ZBox:=⟨3141592000000,3141593000000⟩
private theorem pi_ok:piBox.Holds S π:=by
  norm_num [piBox,ZBox.Holds,S]; constructor <;> linarith[Real.pi_gt_d6,Real.pi_lt_d6]

/-- An interval valid uniformly in x on [0,1]; keep the 4th-power error local
instead of inserting a parameter-independent error at the small inner rings. -/
def sinBox (b:ZBox):ZBox:=
  let v:=divPos (intMulB (monoBox S b 4) 5) 4
  plusB (polyBox S b (fun k=>(trigSigns k).1) 3) ⟨-v.hi,v.hi⟩
theorem sin_sound {b:ZBox}{x:ℝ}(hb:b.Holds S x)(hz:0≤x)(ho:x≤1):
     (sinBox b).Holds S (sin x):=by
  let v:=divPos (intMulB (monoBox S b 4) 5) 4
  have hv:=divPos_sound (d:=4) (by decide) (intMulB_sound 5 (monoBox_sound sp hb 4))
  have top:(S:ℝ)*(x^4*(5/96))≤(v.hi:ℝ):=by
    have eq : x^4*((5:ℝ)/96) = x^4/(Nat.factorial 4:ℝ)*(5:ℤ)/(4:ℤ) := by norm_num [Nat.factorial]; ring
    rw[eq];exact hv.2
  have e:=Real.sin_bound (x:=x) (by rwa[abs_of_nonneg hz])
  rw[abs_of_nonneg hz] at e
  have hh:=abs_le.mp e
  have E:(⟨-v.hi,v.hi⟩:ZBox).Holds S (sin x-(x-x^3/6)):=by
    change (↑(-v.hi):ℝ)≤_ ∧ _≤_
    push_cast;constructor
    · have h:=mul_le_mul_of_nonneg_left hh.1 (show (0:ℝ)≤S by norm_num [S]);linarith
    · exact (mul_le_mul_of_nonneg_left hh.2 (show (0:ℝ)≤S by norm_num [S])).trans top
  have z:=plusB_sound (polyBox_sound sp hb (fun k=>(trigSigns k).1) 3) E
  convert z using 1
  norm_num [polyReal,trigSigns,Finset.sum_range_succ,Nat.factorial];ring

def sumB (f:ℕ→ZBox):ℕ→ZBox
  | 0 => ⟨0,0⟩
  | n+1 => plusB (sumB f n) (f n)

theorem sumB_sound (f:ℕ→ZBox)(g:ℕ→ℝ)(n:ℕ) (h:∀d<n,(f d).Holds S (g d)):
    (sumB f n).Holds S (∑d∈Finset.range n,g d):=by
  induction n with
  |zero=>simp[sumB,ZBox.Holds]
  |succ n ih=>rw[Finset.sum_range_succ];exact plusB_sound (ih (fun d hd=>h d (by omega))) (h n (by omega))

def frequency (L:ℕ):ℕ:=2*(10586664*L/20000000)+1
def capAngle (M:ℕ):ZBox:=divPos piBox (2*(M:ℤ))
def weightsBox (L M:ℕ):ZBox:=
  let a:=capAngle M
  let v:=sumB (fun d=>sinBox (intMulB a (4*(d:ℤ)+3))) 21
  intMulB (mulOut S (sinBox a) v) (2*(L:ℤ)^2)

noncomputable def firstWeights (L M:ℕ):ℝ:=
  let a:=π/(2*(M:ℝ))
  2*(L:ℝ)^2 * sin a * (∑d∈Finset.range 21,sin (((4*(d:ℝ)+3)*a)))

theorem weights_sound (L M:ℕ)(big:1000≤M):(weightsBox L M).Holds S (firstWeights L M):=by
  have m:(1000:ℝ)≤M:=by exact_mod_cast big
  let a:ℝ:=π/(2*(M:ℝ))
  have ha:(capAngle M).Holds S a:=by
    have h:=divPos_sound (d:=2*(M:ℤ)) (by omega) pi_ok
    simpa only [Int.cast_mul,Int.cast_ofNat,Int.cast_natCast] using h
  have az:0≤a:=by dsimp[a];positivity
  have au:a≤1/500:=by dsimp[a];rw[div_le_iff₀ (by positivity)];linarith[pi_lt_four]
  have base:=sin_sound ha az (by linarith)
  have part (d:ℕ)(hd:d<21):
      (sinBox (intMulB (capAngle M) (4*(d:ℤ)+3))).Holds S (sin ((4*(d:ℝ)+3)*a)):=by
    have b:=intMulB_sound (4*(d:ℤ)+3) ha
    have h:((intMulB (capAngle M) (4*(d:ℤ)+3))).Holds S ((4*(d:ℝ)+3)*a):=by
      simpa only [Int.cast_add,Int.cast_mul,Int.cast_ofNat,Int.cast_natCast,mul_comm a] using b
    apply sin_sound h (by positivity)
    have u:(d:ℝ)≤20:=by exact_mod_cast (show d≤20 by omega)
    nlinarith[mul_le_mul_of_nonneg_left au (show (0:ℝ)≤4*d+3 by positivity)]
  have u:=mulOut_sound sp base (sumB_sound (fun d:ℕ=>sinBox (intMulB (capAngle M) (4*(d:ℤ)+3))) (fun d:ℕ=>sin ((4*(d:ℝ)+3)*a)) 21 part)
  have h:=intMulB_sound (2*(L:ℤ)^2) u
  convert h using 1
  unfold firstWeights;push_cast;dsimp[a];ring
def originalMassRows:Array (List ℕ):= #[[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 208, 224, 244, 260, 278, 294, 314, 330, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 208, 224, 244, 260, 276, 296, 312, 332, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 208, 224, 242, 260, 278, 296, 312, 330, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 208, 224, 242, 260, 278, 296, 312, 330, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 208, 224, 242, 260, 278, 294, 314, 330, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 208, 224, 242, 260, 278, 294, 314, 330, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 206, 226, 242, 260, 278, 294, 312, 330, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 206, 226, 242, 260, 276, 296, 312, 330, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 206, 224, 244, 258, 278, 296, 312, 330, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 206, 224, 242, 260, 278, 294, 314, 330, 346, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 206, 224, 242, 260, 278, 294, 312, 330, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 208, 224, 242, 260, 278, 294, 312, 330, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 208, 224, 242, 260, 276, 296, 312, 330, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 208, 224, 242, 260, 276, 296, 312, 330, 346, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 208, 224, 242, 260, 276, 294, 314, 328, 348, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 208, 224, 242, 258, 278, 294, 312, 330, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 206, 226, 242, 258, 278, 294, 312, 330, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 206, 224, 242, 260, 278, 294, 312, 330, 346, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 206, 224, 242, 260, 276, 296, 312, 328, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 206, 224, 242, 260, 276, 294, 312, 330, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 206, 224, 242, 260, 276, 294, 312, 330, 346, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 206, 224, 242, 258, 278, 294, 312, 330, 346, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 188, 206, 224, 242, 258, 278, 294, 312, 328, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 186, 208, 224, 242, 258, 278, 294, 312, 328, 348, 364],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 186, 208, 224, 240, 260, 276, 294, 312, 330, 346, 366],[13, 30, 48, 68, 84, 100, 120, 136, 154, 172, 190, 208, 224, 244, 260, 278, 294, 314, 330, 348, 366]]
def rowIndices:Array ℕ:=#[2, 15, 1, 13, 25, 12, 24, 10, 22, 9, 21, 7, 19, 6, 18, 4, 16, 3, 15, 1, 13, 0, 12, 24, 10, 22, 9, 21, 7, 19, 6, 18, 4, 16, 3, 15, 1, 13, 0, 12, 24, 10, 22, 9, 21, 7, 19, 6, 18, 4]
def rowIx (i:Fin 50):ℕ:=rowIndices[i.val]!
def massTotal (i:Fin 50):ℕ:=(originalMassRows[rowIx i]!).sum
def period (i:Fin 50):ℕ:=950+i.val
def pass (i:Fin 50):Prop:=let L:=period i;let w:=weightsBox L (frequency L);1000≤frequency L ∧ (2*(massTotal i:ℤ)-9)*S<2*w.lo ∧ 2*w.hi<(2*(massTotal i:ℤ)+9)*S
instance (i:Fin 50):Decidable (pass i):=by unfold pass;infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem computed :∀i:Fin 50,pass i:=by decide
/-- All fifty actual transition degrees satisfy the 21-ring cumulative rounding
bound in the original latitude self-map (choose the stored row, with the new
954 row equal to the original first row). True trigonometric weights, no Arb premise. -/
theorem cumulative (i:Fin 50):|(massTotal i:ℝ)-firstWeights (period i) (frequency (period i))|<9/2:=by
  obtain ⟨big,h,j⟩:=computed i
  obtain ⟨lo,hi⟩:=weights_sound (period i) (frequency (period i)) big
  have hl:(2*(massTotal i:ℝ)-9)*S<2*((weightsBox (period i) (frequency (period i))).lo:ℝ):=by exact_mod_cast h
  have hu:2*((weightsBox (period i) (frequency (period i))).hi:ℝ)<(2*(massTotal i:ℝ)+9)*S:=by exact_mod_cast j
  rw[abs_lt];norm_num [S] at lo hi hl hu;constructor <;> linarith
end SphericalDesigns.Construction.Transition.Mass
