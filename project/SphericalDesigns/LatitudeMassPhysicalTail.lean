import SphericalDesigns.LatitudeSingleAlias
import SphericalDesigns.LatitudeMassDFT
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Real Complex Finset SphereCert.Support
noncomputable section
set_option maxHeartbeats 600000
def massShapeQ:ℚ:=(15/2:ℚ)^12+2*∑i:Fin 12,((12:ℕ).choose (i.val+1):ℚ)*Beta.gammaUpper i*(15/2)^(11-i.val)
lemma massShape_eq:(massShapeQ:ℝ)=shapeR (15/2):=by unfold shapeR massShapeQ;push_cast;rfl
lemma massTailM:tailM 24 (15/2) ≤ 400000000000000000:=by
 have hp:(6:ℝ)^12≤(2*Real.pi)^12:=pow_le_pow_left₀ (by norm_num) (by linarith only[Real.pi_gt_three]) _
 have c:24*massShapeQ≤400000000000000000*6^12:=by decide +kernel
 have cc:(24:ℝ)*(massShapeQ:ℝ)≤400000000000000000*6^12:=by exact_mod_cast c
 unfold tailM;rw[←massShape_eq];apply (div_le_iff₀ (by positivity)).mpr
 exact cc.trans (mul_le_mul_of_nonneg_left hp (by norm_num))
theorem actual_mass_decay (s:Bool)(i:Fin 50){l:ℤ}(hl:l≠0):
 ‖coeff (BoxFFT.massActual s i) l‖≤tailM 24 (15/2)/|(l:ℝ)|^12:=by
 obtain ⟨a,t,dd,_,h,v⟩:=true_parameters i
 unfold BoxFFT.massActual
 rw[←funext (mass_ident s a (Transition.Geom.spacing i)),glued_coeff (mass_chain s _ _)]
 exact (mass_decay s a.le t h v dd hl).trans_eq (by unfold tailM;rw[mul_pow];ring)
theorem actual_mass_accuracy (s:Bool)(i:Fin 50)(k:ℤ)(hk:|k|≤125):
 ‖sample (BoxFFT.massActual s i) (BoxFFT.massCont s i) 1024 k-physCoeff (BoxFFT.massActual s i) k‖ < 24/10^17:=by
 apply lt_of_le_of_lt (single_alias _ (fun _ h=>actual_mass_decay s i h) k hk)
 calc 2*tailM 24 (15/2)/(11*898^11) ≤ 2*400000000000000000/(11*898^11):=by gcongr;exact massTailM
      _ < 24/10^17:=by norm_num
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
