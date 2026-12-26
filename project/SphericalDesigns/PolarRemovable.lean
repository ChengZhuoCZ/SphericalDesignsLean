import SphericalDesigns.PolarPhiBound
import SphericalDesigns.PolarDefectGrid
import Mathlib.Analysis.Complex.RemovableSingularity
namespace SphericalDesigns.Construction.PolarSinc
open Complex Metric Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 1500000
lemma mul_sincC(z:ℂ):z*sincC z=Complex.sin z:=by
 by_cases hz:z=0
 · simp[hz]
 · rw[sincC,if_neg hz];field_simp
lemma sincC_eq_dslope : sincC=dslope Complex.sin 0:=by
 funext z;by_cases zz:z=0
 · subst z;simp[sincC,dslope_same,Complex.deriv_sin]
 · rw[dslope_of_ne _ zz];simp[sincC,zz,slope,div_eq_inv_mul]
lemma sincC_entire : Differentiable ℂ sincC:=by
 rw[sincC_eq_dslope,←differentiableOn_univ]
 exact (Complex.differentiableOn_dslope (s:=univ) (c:=0) Filter.univ_mem).mpr Complex.differentiable_sin.differentiableOn
lemma sincC_ne (z:ℂ)(hz:‖z‖<3):sincC z≠0:=by
 by_cases h:z=0
 · simp[sincC,h]
 rw[sincC,if_neg h];apply div_ne_zero _ h
 intro hs
 obtain ⟨n,hn⟩:=Complex.sin_eq_zero_iff.mp hs
 have nn:n≠0:=by intro h0;subst n;simp at hn;exact h hn
 have hn1:1≤‖(n:ℂ)‖:=by rw[Complex.norm_intCast];exact_mod_cast Int.one_le_abs nn
 rw[hn,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos Real.pi_pos] at hz
 nlinarith only[hz,hn1,Real.pi_gt_three,mul_nonneg (sub_nonneg.mpr hn1) Real.pi_pos.le]
lemma recC_diff : DifferentiableOn ℂ (fun z=> (sincC z)⁻¹) (ball 0 3):=by
 exact sincC_entire.differentiableOn.inv (fun z hz=>sincC_ne z (by simpa using hz))
lemma phiC_diff : DifferentiableOn ℂ phiC (ball 0 (27/10)):=by
 apply (Complex.differentiableOn_compl_singleton_and_continuousAt_iff (ball_mem_nhds _ (by norm_num))).mp
 constructor
 · intro z hz
   have diff:=recC_diff.differentiableAt (x:=z) (isOpen_ball.mem_nhds (by
     have h:‖z‖<27/10:=by simpa using hz.1
     simpa only[mem_ball,dist_zero_right] using (show ‖z‖<3 by linarith)))
   exact ((diff.sub_const 1).div differentiableAt_id (by simpa using hz.2)).differentiableWithinAt
 · apply Metric.continuousAt_iff.mpr;intro ε εp
   refine ⟨min 1 (ε*5/26),lt_min (by norm_num) (by positivity),?_⟩
   intro z hz;rw[dist_zero_right] at hz
   rw[dist_eq_norm];have b:=phi_lipschitz z 0 (by have:=lt_of_lt_of_le hz (min_le_left ..);linarith) (by norm_num)
   rw[sub_zero] at b;have:=lt_of_lt_of_le hz (min_le_right ..);linarith
/-- Exact even analytic extension of the first term of the decomposed discrepancy. -/
def aExt(e u:ℂ):ℂ:=sincC ((u+e)/4)*sincC ((u-e)/4)/(16*Complex.cos (e/2))
def bExt(H e X u:ℂ):ℂ:=
  H*(phiC (H*(u+e))-phiC (H*(u-e)))/(4*e*Complex.cos (e/2))-
    X*((sincC (H*(u+e)))⁻¹+(sincC (H*(u-e)))⁻¹)/(8*H)
def dExt(H e X u:ℂ):ℂ:=aExt e u+Complex.cos (u/2)*bExt H e X u
lemma aExt_eq(e u:ℂ)(ep:u+e≠0)(em:u-e≠0)(d:Complex.cos (e/2)≠0) :
 aExt e u=(Complex.cos (u/2)-Complex.cos (e/2))/(2*Complex.cos (e/2)*(e^2-u^2)):=by
 have k:e^2-u^2= -(u+e)*(u-e):=by ring
 rw[Complex.cos_sub_cos,k,show (u/2+e/2)/2=(u+e)/4 by ring,show (u/2-e/2)/2=(u-e)/4 by ring]
 unfold aExt;rw[sincC,if_neg (div_ne_zero ep (by norm_num)),sincC,if_neg (div_ne_zero em (by norm_num))]
 field_simp;ring
/-- Algebraic cancellation uses the exact value C+eX=2H/(ed). -/
lemma decomposition(H e X c d u p q:ℂ)(Hn:H≠0)(en:e≠0)(dn:d≠0)(ep:u+e≠0)(em:u-e≠0):
 let C:=2*H/(e*d)-e*X
 c/2*((C-u*X)*p/(4*H*(e+u))+(C+u*X)*q/(4*H*(e-u)))-1/(2*(e^2-u^2))=
 (c-d)/(2*d*(e^2-u^2))+c*(((p-1)/(u+e)-(q-1)/(u-e))/(4*e*d)-X*(p+q)/(8*H)):=by
 dsimp;rw[show e^2-u^2= -(u+e)*(u-e) by ring,show e-u= -(u-e) by ring,add_comm e u];field_simp;ring
#print axioms phiC_diff
#print axioms aExt_eq
#print axioms decomposition
end
end SphericalDesigns.Construction.PolarSinc
