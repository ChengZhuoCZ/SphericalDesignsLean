import SphericalDesigns.Direct954.Truncation
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open EndpointMatrix Matrix Finset Real
set_option maxHeartbeats 1500000
set_option maxRecDepth 15000
def residual(b v:Array ℤ)(i:ℕ):ℤ:=16*((List.range 250).map (fun j=>cellT i j*v[j]!)).sum-b[i]!*sc
noncomputable section
def sol(v:Array ℤ)(i:I250):ℝ:=(v[i.val]!:ℝ)/10^12
def rhs(v:Array ℤ)(i:I250):ℝ:=(v[i.val]!:ℝ)/(16*10^12)
theorem actual_defect (b v:Array ℤ)(i:I250):
 (op Tm (sol v) i-rhs b i)=(residual b v i.val:ℝ)/(16*(sc:ℝ)*10^12):=by
 rw[op_eval]
 unfold Tm realM sol rhs residual
 rw[finite_sum]
 simp_rw [EqT]
 push_cast
 have z:(sc:ℝ)≠0:=by norm_num[sc]
 simp_rw [show ∀q w:ℝ,(q/(sc:ℝ))*(w/10^12)=q*w/((sc:ℝ)*10^12) by intro q w;ring]
 rw[←sum_div];field_simp [z] <;>ring
#print axioms actual_defect
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
