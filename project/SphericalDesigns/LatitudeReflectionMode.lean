import SphericalDesigns.LatitudeExteriorGrid
import SphericalDesigns.ExteriorTransfer
namespace SphericalDesigns.Construction.Latitude.Kernel
open SphericalDesigns.Construction.BoxFFT Real Complex Set
noncomputable section
set_option maxHeartbeats 1100000
def reflectRequest(a:ℝ)(X Y:ℂ)(u:ℝ):ℂ:=phiP (u/a)*reflected (1/2) u X Y
def colX(c:Bool):ℂ:=if c then 1 else 0
def colY(c:Bool):ℂ:=if c then 0 else 1
lemma special_request{a:ℝ}(az:a≠0)(x:ℝ)(X Y:ℂ):
 reflectRequest a X Y (a*x)=phiP x*reflected (1/2) (a*x) X Y ∧
 reflectRequest a X Y (a*x-a)=(-phiP x)*reflected (1/2) (a*x-a) X Y:=by
 have t:phiP (x-1)= -phiP x:=by
  have h:=phi_shift (x-1);rw[sub_add_cancel] at h;linear_combination h
 simp only[reflectRequest,show a*x/a=x by field_simp,show (a*x-a)/a=x-1 by field_simp <;>ring,t,and_self]
lemma exterior_pair(c r:Bool){a:ℝ}(az:a≠0)(x:ℝ)(d:Real.sin (a/2)≠0):
 component r (pairAt a x (reflectRequest a (colX c) (colY c)))=exteriorActual r c a x:=by
 obtain ⟨u,p⟩:=special_request az x (colX c) (colY c)
 have dif:(1/2:ℝ)*(a*x-(a*x-a))=a/2:=by ring
 have mid:(1/2:ℝ)*(a*x+(a*x-a))=a*(x-1/2):=by ring
 rw[pairAt,u,p,rawExterior (by norm_num) (by simpa only[dif] using d),external_atom _ _ _ _ d]
 cases r <;>cases c <;>
  simp only[component,colX,colY,parityI,atom,mid,dif,ite_false,ite_true,Bool.false_eq_true,reduceCtorEq] <;>
  push_cast <;>ring
/-- Equality of the genuine continuously blended entries, not just their
sampled row estimates, at all aliases of every needed cosine. -/
theorem reflection_symbol(c:Bool){a x:ℝ}(trans:1<a*(1-1/20))(d:Real.sin (a/2)≠0)
 (xx:x∈Icc (-(1/2):ℝ) (1/2))(k:ℤ)(w:|a*(x+k)|≤1):
 linFrequency (1/2) (a*(x+k)) (Operator.blendF (exteriorActual true c a) x)
   (Operator.blendF (exteriorActual false c a) x)=
 phiP (x+(k:ℝ))*reflected (1/2) (a*(x+k)) (colX c) (colY c):=by
 have nz:a≠0:=by intro h;rw[h,zero_mul] at trans;linarith
 have h:=every_alias trans d xx (reflectRequest a (colX c) (colY c)) k w
 have eq(r:Bool):component r (kernelPair a x (reflectRequest a (colX c) (colY c)))=
      Operator.blendF (exteriorActual r c a) x:=by
  unfold kernelPair Operator.blendF
  rw[←exterior_pair c r nz x d,←exterior_pair c r nz (x+1) d]
  cases r <;>simp[combine,component]
 rw[←eq true,←eq false]
 simpa only[component,ite_true,Bool.false_eq_true,ite_false,reflectRequest,
   show a*(x+(k:ℝ))/a=x+k by field_simp] using h
#print axioms reflection_symbol
end
end SphericalDesigns.Construction.Latitude.Kernel
