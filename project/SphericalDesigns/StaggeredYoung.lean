import SphericalDesigns.PolygonAngles
import SphericalDesigns.Interval.ResidueCosts
namespace SphericalDesigns.Construction.Staggered
open Finset Complex
open Latitude.PhysicalMass954.BoxCert
noncomputable section
def phaseZ (m:ℤ)(θ:ℝ):ℂ:=Complex.exp (((m:ℝ)*θ:ℝ)*Complex.I)
lemma unitZ (m:ℤ)(θ:ℝ):‖phaseZ m θ‖=1:=Complex.norm_exp_ofReal_mul_I _
lemma half_shift {q:ℕ}(hq:0<q)(r k:ℤ)(s:ℝ):
 phaseZ (r+k*(q:ℤ)) (anchorAngle q (s+1/2))=
 phaseZ r (Real.pi/q)*((-1:ℂ)^k*phaseZ (r+k*(q:ℤ)) (anchorAngle q s)):=by
 have qp:(q:ℂ)≠0:=by exact_mod_cast hq.ne'
 have t:((-1:ℂ)^k)=Complex.exp ((k:ℂ)*(Real.pi*Complex.I)):=by rw[Complex.exp_int_mul,Complex.exp_pi_mul_I]
 rw[t];unfold phaseZ anchorAngle
 rw[←Complex.exp_add,←Complex.exp_add]
 congr 1;push_cast;field_simp;ring
lemma sum_half_energy (x y:ℂ):
 ‖x‖^2+‖y‖^2=2*(‖(x+y)/2‖^2+‖(x-y)/2‖^2):=by
 have h:=parallelogram_law_with_norm ℝ x y
 simp only[norm_div,Complex.norm_ofNat] 
 nlinarith only [h]
/-- Equal pair, half a mesh apart, all signed orders in the whole bin r+qℤ,
represented without an artificial congruence class from beyond the cutoff. -/
theorem paired_exact {q:ℕ}(hq:0<q){I:Type*}(S:Finset I)(r:ℤ)(k:I→ℤ)
 (a b:I→ℂ)(s:ℝ):
 (‖∑i∈S,phaseZ (r+k i*(q:ℤ)) (anchorAngle q s)*a i‖^2+
  ‖∑i∈S,phaseZ (r+k i*(q:ℤ)) (anchorAngle q (s+1/2))*b i‖^2)=
 2*(‖∑i∈S,phaseZ (r+k i*(q:ℤ)) (anchorAngle q s)*((a i+(-1:ℂ)^(k i)*b i)/2)‖^2+
    ‖∑i∈S,phaseZ (r+k i*(q:ℤ)) (anchorAngle q s)*((a i-(-1:ℂ)^(k i)*b i)/2)‖^2):=by
 let w i:=phaseZ (r+k i*(q:ℤ)) (anchorAngle q s)
 let y i:=(-1:ℂ)^(k i)*b i
 have e:(∑i∈S,phaseZ (r+k i*(q:ℤ)) (anchorAngle q (s+1/2))*b i)=phaseZ r (Real.pi/q)*(∑i∈S,w i*y i):=by
   rw[mul_sum];apply sum_congr rfl;intro i _;rw[half_shift hq];unfold w y;ring
 rw[e,norm_mul,unitZ,one_mul,sum_half_energy]
 rw[←sum_add_distrib,←sum_sub_distrib,Finset.sum_div,Finset.sum_div]
 congr 3 <;>apply congrArg norm <;>apply sum_congr rfl <;>intro i hi <;>unfold w y <;>ring
/-- Checkable diagonal witness for a single residue sum. Negative tail terms
remain in the proof rather than being silently dropped. -/
inductive Fits {I:Type*} [DecidableEq I] (s:Finset I)(w:I→ℝ):Prop where
 | discard (h:∀i∈s,w i≤0):Fits s w
 | sole (i:I)(h:s={i})(hi:w i≤1):Fits s w
 | cost (i:I)(hi:i∈s)(β:ℝ)(p:I→ℝ)(hβ:0<β)(hb:β<1)(self:w i≤β)
     (hp:∀j∈s.erase i,0<p j)(ht:∑j∈s.erase i,1/p j≤1)
     (hw:∀j∈s.erase i,w j≤-(β/(1-β))*p j):Fits s w
theorem minorant {I:Type*}[DecidableEq I](s:Finset I)(w:I→ℝ)(hf:Fits s w)(a:I→ℂ):
 ∑i∈s,w i*‖a i‖^2≤‖∑i∈s,a i‖^2:=by
 cases hf with
 |discard h=>exact (sum_nonpos fun i hi=>mul_nonpos_of_nonpos_of_nonneg (h i hi) (sq_nonneg _)).trans (sq_nonneg _)
 |sole i h hi=>subst s;simp only[sum_singleton];simpa using mul_le_mul_of_nonneg_right hi (sq_nonneg ‖a i‖)
 |cost i hi β p hβ hb self hp ht hw=>
  have z:=SphereCert.Support.residue_cost_inequality (s.erase i) a (a i) p β hβ hb hp ht
  have rem:=sum_le_sum fun j (hj:j∈s.erase i)=>mul_le_mul_of_nonneg_right (hw j hj) (sq_nonneg ‖a j‖)
  have eq: (∑j∈s.erase i, -(β/(1-β))*p j*‖a j‖^2)= -(β/(1-β))*(∑j∈s.erase i,p j*‖a j‖^2):=by rw[mul_sum];apply sum_congr rfl;intro j _;ring
  rw[eq] at rem
  rw[←add_sum_erase s _ hi,←add_sum_erase s a hi]
  apply le_trans _ z
  linarith only[rem,mul_le_mul_of_nonneg_right self (sq_nonneg ‖a i‖)]
#print axioms paired_exact
#print axioms minorant
end
end SphericalDesigns.Construction.Staggered
