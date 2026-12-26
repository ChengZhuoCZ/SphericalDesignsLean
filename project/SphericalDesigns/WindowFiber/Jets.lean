import SphericalDesigns.WindowFiber.GridClass
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
namespace SphericalDesigns.Wind
open Finset Complex ZMod SphericalDesigns.Construction
noncomputable section
set_option maxHeartbeats 1200000
def gridValue {L M:ℕ}[NeZero M](B:Frequencies L→ℂ)(j:ZMod M):ℂ:=
 ∑i,B i*stdAddChar ((signedK i:ZMod M)*j)
lemma spectral_cap {L M:ℕ}[NeZero M](lm:L<M)(B:Frequencies L→ℂ):
 (∑j:ZMod M,‖gridValue B j‖^2)≤2*(M:ℝ)*(∑i,‖B i‖^2):=by
 rw[show (∑j:ZMod M,‖gridValue B j‖^2)=(M:ℝ)*∑r:ZMod M,‖∑i∈classOf L M r,B i‖^2 from sampled_ring_energy signedK B]
 have sub(r:ZMod M):‖∑i∈classOf L M r,B i‖^2≤2*∑i∈classOf L M r,‖B i‖^2:=by
   let D:=classOf L M r
   have cap:(D.card:ℝ)≤2:=by exact_mod_cast class_size lm r
   have cs:=sum_mul_sq_le_sq_mul_sq D (fun _=> (1:ℝ)) (fun i=>‖B i‖)
   simp only[one_mul,one_pow,sum_const,nsmul_eq_mul,mul_one] at cs
   refine (sq_le_sq₀ (norm_nonneg _) (sum_nonneg (fun _ _=>norm_nonneg _))).mpr (norm_sum_le _ _) |>.trans ?_
   exact cs.trans (mul_le_mul_of_nonneg_right cap (sum_nonneg fun _ _=>sq_nonneg _))
 have tot:=sum_le_sum (s:=univ) (fun r _=>sub r)
 rw[←mul_sum] at tot
 have ee:(∑r:ZMod M,∑i∈classOf L M r,‖B i‖^2)=∑i,‖B i‖^2:=by
   simpa only[classOf] using (sum_fiberwise univ (fun i:Frequencies L=>(signedK i:ZMod M)) (fun i=>‖B i‖^2))
 rw[ee] at tot
 simpa only [←mul_assoc,mul_comm (M:ℝ) 2] using (mul_le_mul_of_nonneg_left tot (show 0≤(M:ℝ) by positivity))
def energy {L:ℕ}(M:ℕ)(B:Frequencies L→ℂ):ℝ:=Real.sqrt (2*(M:ℝ)*(∑i,‖B i‖^2))
lemma energy_sq {L:ℕ}(M:ℕ)(B:Frequencies L→ℂ):(energy M B)^2=2*(M:ℝ)*∑i,‖B i‖^2:=Real.sq_sqrt (by positivity)
def jetCoeff {L:ℕ}(B:Frequencies L→ℂ)(n:ℕ)(i:Frequencies L):ℂ:=(Complex.I*(valK i:ℂ))^n*B i
lemma jet_bound{L:ℕ}(l:0<L)(B:Frequencies L→ℂ)(n:ℕ)(i:Frequencies L):‖jetCoeff B n i‖≤‖B i‖:=by
 have h:=abs_le.mpr (val_limits l i)
 simp only[jetCoeff,norm_mul,norm_pow,Complex.norm_I,Complex.norm_real,Real.norm_eq_abs,one_mul]
 simpa only[one_mul] using (mul_le_mul_of_nonneg_right (pow_le_one₀ (abs_nonneg _) h) (norm_nonneg (B i)))
abbrev SampleVec(M:ℕ):=EuclideanSpace ℂ (ZMod M)
def jetTerm{L M:ℕ}[NeZero M](B:Frequencies L→ℂ)(d:ZMod M→ℝ)(n:ℕ):SampleVec M:=
 WithLp.toLp 2 fun j=>((d j:ℂ)^n/(n.factorial:ℂ))*gridValue (jetCoeff B n) j
lemma jet_norm {L M:ℕ}[NeZero M](l:0<L)(lm:L<M)(B:Frequencies L→ℂ)(d:ZMod M→ℝ)
 {D:ℝ}(hz:0≤D)(hb:∀j,|d j|≤D)(n:ℕ):
 ‖jetTerm B d n‖≤(D^n/(n.factorial:ℝ))*energy M B:=by
 have nn:0≤D^n/(n.factorial:ℝ):=by positivity
 apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg nn (show 0≤energy M B from Real.sqrt_nonneg _))).mp
 rw[EuclideanSpace.norm_sq_eq,mul_pow,energy_sq]
 calc
  _≤∑j:ZMod M,(D^n/(n.factorial:ℝ))^2*‖gridValue (jetCoeff B n) j‖^2:=by
    apply sum_le_sum;intro j _
    change ‖((d j:ℂ)^n/(n.factorial:ℂ))*gridValue (jetCoeff B n) j‖^2≤_
    rw[norm_mul,mul_pow,norm_div,norm_pow,Complex.norm_real,Real.norm_eq_abs,Complex.norm_natCast]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    apply (sq_le_sq₀ (by positivity) nn).mpr
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) (hb j) _) (by positivity)
  _=(D^n/(n.factorial:ℝ))^2*∑j:ZMod M,‖gridValue (jetCoeff B n) j‖^2:=by rw[mul_sum]
  _≤_:=by
    apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
    apply (spectral_cap lm _).trans
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply sum_le_sum;intro i _
    exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mpr (jet_bound l B n i)
#print axioms spectral_cap
#print axioms jet_norm
end
end SphericalDesigns.Wind
