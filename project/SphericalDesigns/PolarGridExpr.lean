import SphericalDesigns.PolarGridAngles
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 820000
inductive Expr where
| rat(q:ℚ) | pi | trig(sine:Bool)(piMode:Bool)(q:ℚ)
| neg(x:Expr) | inv(x:Expr) | add(x y:Expr) | mul(x y:Expr)
deriving Repr
def Expr.val : Expr→ℝ
 | .rat q => q
 | .pi => Real.pi
 | .trig s p q => (if s then Real.sin else Real.cos) (if p then Real.pi*q else (q:ℝ))
 | .neg x => -x.val
 | .inv x => x.val⁻¹
 | .add x y=> x.val+y.val
 | .mul x y=> x.val*y.val
def trigBox(s p:Bool)(q:ℚ):ZBox:=
 let b:=if p then wholePi q else phase300 q
 if s then b.im else b.re
def Expr.box:Expr→ZBox
 | .rat q=>ratCell Q300 q
 | .pi=>piWide
 | .trig s p q=>trigBox s p q
 | .neg x=>negB x.box
 | .inv x=>reciprocal Q300 x.box
 | .add x y=>plusB x.box y.box
 | .mul x y=>mulOut Q300 x.box y.box
def Expr.check:Expr→Bool
 | .rat _ | .pi=>true
 | .trig _ _ q=>decide (|q|≤2)
 | .neg x=>x.check
 | .inv x=>x.check && strict x.box
 | .add x y | .mul x y=>x.check && y.check
theorem trigBox_ok (s p:Bool)(q:ℚ)(h:|q|≤2):
 (trigBox s p q).Holds Q300 ((if s then Real.sin else Real.cos) (if p then π*q else (q:ℝ))):=by
 cases p
 · have a:=rationalPhase_ok q h
   cases s
   · simpa only[trigBox,Bool.false_eq_true,ite_false,thetaPhase_re] using a.1
   · simpa only[trigBox,Bool.false_eq_true,ite_false,ite_true,thetaPhase_im] using a.2
 · have a:=wholePi_valid q h
   cases s
   · simpa only[trigBox,Bool.false_eq_true,ite_false,ite_true,thetaPhase_re] using a.1
   · simpa only[trigBox,ite_true,thetaPhase_im] using a.2
theorem Expr.sound (x:Expr)(ok:x.check):x.box.Holds Q300 x.val:=by
 induction x with
 | rat q=>exact ratCell_sound _ _
 | pi=>exact piWide_ok
 | trig s p q=>exact trigBox_ok _ _ _ (of_decide_eq_true ok)
 | neg x ih=>exact negB_sound (ih ok)
 | inv x ih=>
    obtain ⟨u,v⟩:=Bool.and_eq_true_iff.mp ok
    exact reciprocal_ok (by decide) (of_decide_eq_true v) (ih u)
 | add x y ih jh=>
    obtain ⟨u,v⟩:=Bool.and_eq_true_iff.mp ok
    exact plusB_sound (ih u) (jh v)
 | mul x y ih jh=>
    obtain ⟨u,v⟩:=Bool.and_eq_true_iff.mp ok
    exact mulOut_sound (by decide) (ih u) (jh v)
instance : Add Expr:=⟨Expr.add⟩
instance : Neg Expr:=⟨Expr.neg⟩
instance : Sub Expr:=⟨fun x y=>x+ -y⟩
instance : Mul Expr:=⟨Expr.mul⟩
instance : Div Expr:=⟨fun x y=>x*y.inv⟩
@[simp] theorem add_v(x y:Expr):(x+y).val=x.val+y.val:=rfl
@[simp] theorem sub_v(x y:Expr):(x-y).val=x.val-y.val:=by rfl
@[simp] theorem mul_v(x y:Expr):(x*y).val=x.val*y.val:=rfl
@[simp] theorem div_v(x y:Expr):(x/y).val=x.val/y.val:=rfl
@[simp] theorem rat_v(q:ℚ):(Expr.rat q).val=(q:ℝ):=rfl
#print axioms Expr.sound
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
