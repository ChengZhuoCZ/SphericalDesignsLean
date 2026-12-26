import SphericalDesigns.Box954.Dual.Data
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.SourceSolve954.AdjointFinite
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
open Real Finset ExactWordConvolution Kernel.Characteristic.Direct954 Joint954 SourceSolve Full EndpointMatrix
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1050000
def witness(x y n s:ℕ):AWitness:=⟨x,y,n,s⟩
theorem checks_sound {x y nn ns:ℕ}{c:Bool}(ok:checks x y nn ns c):
 (witness x y nn ns).check c:=by
 rcases ok with ⟨hx,hy,ho,hi,hh⟩
 let a:=witness x y nn ns
 change x<B104^125 ∧ y<B104^125 ∧ (if c then nn else ns)<B104^250 ∧ _ ∧ _
 refine ⟨by simpa only[B104,←pow_mul] using hx,by simpa only[B104,←pow_mul] using hy,
   by simpa only[B104,←pow_mul] using ho,?_,?_⟩
 · intro i
   obtain ⟨xi,yi⟩:=hi i
   rw[←Joint954.dig_eq,←Joint954.dig_eq,Int.abs_eq_natAbs,Int.abs_eq_natAbs]
   exact_mod_cast And.intro xi yi
 · unfold word at hh;rw[off125,off250] at hh
   exact hh
theorem fast_w(x y nn ns i:ℕ):(witness x y nn ns).w i=ww x y i:=by
 rw[ww,Joint954.dig_eq]
 unfold AWitness.w AWitness.input sel;by_cases h:i<125 <;>simp [h,witness]
/-- The only bridge needed for the canonical 750 linear coefficients. It is
independent of the row, the parameter box, and the nonlinear coordinate. -/
def SameLinear:Prop:=∀c s:Bool,∀i:ℤ,cfun (classIx c) (classIx s) i=under c s i
theorem fast_residual (L:SameLinear)(x y nn ns r i:ℕ):
 res x y nn ns r i=adjResidual (witness x y nn ns) muls[r]! (decide (r<58)) (r%58) i:=by
 unfold res adjResidual adjSeed;dsimp only
 rw[fast_w,Joint954.dig_eq]
 have rc:(if r<58 then 0 else 1)=classIx (decide (r<58)):=by simp [classIx]
 have si:(if i<125 then 0 else 1)=classIx (sel i):=by simp [classIx,sel]
 have u:=L false (sel i) (-((i%125:ℕ):ℤ))
 change cfun 1 (classIx (sel i)) _=_ at u
 rw[rc,si,L,u];by_cases t:i<125 <;>simp [AWitness.output,witness,sel,t,sc]
theorem fast_sum (L:SameLinear)(x y nn ns r:ℕ):
 resTotal x y nn ns r = adjResidualSum (witness x y nn ns) muls[r]! (decide (r<58)) (r%58):=by
 unfold resTotal adjResidualSum;simp_rw [fast_residual L]
theorem true_operator_row{r x y nn ns:ℕ}(L:SameLinear)(cc:∀b,checks x y nn ns b)
 (residual:resTotal x y nn ns r≤70*2^20*2^48):
 ‖rowCL (sr (decide (r<58)) (r%58) muls[r]!)-(rowCL (wr (witness x y nn ns))).comp (reference 4)‖≤7/10^11:=by
 have re:=residual;rw[fast_sum L] at re
 exact adjoint_discrete _ _ _ _ (fun b=>checks_sound (cc b)) re
#print axioms checks_sound
#print axioms true_operator_row
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.FastDual
