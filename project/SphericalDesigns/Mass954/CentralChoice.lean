import SphericalDesigns.Mass954.Tie
import SphericalDesigns.Mass954.Convolution
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Finset BoxFFT
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 650000
/-- The effect of the alternative admissible odd midpoint (455059 instead of
455057). No mirror relation is assumed of the analytic response. -/
def otherVec (j:Fin 504):ℂ:=trueVec j + (if j=(251:Fin 504) then 2 else 0)
theorem mass_response(c:Bool)(r:ℤ):
 (∑j:Fin 504,Mass954.actualKernel c (r-j.val)*otherVec j)
  = trueMass c r+2*Mass954.actualKernel c (r-251):=by
 unfold otherVec trueMass
 simp_rw[mul_add];rw[sum_add_distrib]
 have isol:(∑j:Fin 504,Mass954.actualKernel c (r-j.val)*(if j=251 then 2 else 0))=
            2*Mass954.actualKernel c (r-251):=by
    rw[sum_eq_single (251:Fin 504)]
    · simp [mul_comm]
    · intro j _ ne;rw[if_neg ne,mul_zero]
    · simp
 rw[isol]
/-- Any latitude-local linear mass term changes by precisely the difference of
the two central rows, including for a nonsymmetric displacement vector. -/
def otherMass(j:Fin 504):ℤ:=(mass j.val:ℤ)+(if j=(251:Fin 504) then 2 else 0)-
 (if j=(252:Fin 504) then 2 else 0)
theorem weighted_response (a:Fin 504→ℝ):
 (∑j,(otherMass j:ℝ)*a j)=(∑j,(mass j.val:ℝ)*a j)+2*(a 251-a 252):=by
 unfold otherMass
 push_cast
 simp_rw[sub_mul,add_mul,ite_mul,zero_mul];rw[sum_sub_distrib,sum_add_distrib]
 simp only[sum_ite_eq',mem_univ,if_true];ring
#print axioms mass_response
#print axioms weighted_response
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
