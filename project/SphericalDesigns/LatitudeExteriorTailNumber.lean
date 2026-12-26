import SphericalDesigns.LatitudeSingleAlias
import SphericalDesigns.LatitudeDFTData
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 1400000
def S5:ℚ:=5^12+2*∑i:Fin 12,((12:ℕ).choose (i.val+1):ℚ)*Beta.gammaUpper i*5^(11-i.val)
lemma S5_eq:(S5:ℝ)=shapeR 5:=by unfold shapeR S5;push_cast;rfl
lemma crudeM:tailM 8 5 ≤ 120000000000000000:=by
  have hp:(6:ℝ)^12≤(2*Real.pi)^12:=pow_le_pow_left₀ (by norm_num) (by linarith only[Real.pi_gt_three]) _
  have chk:8*S5≤120000000000000000*6^12:=by decide +kernel
  have hc:(8:ℝ)*(S5:ℝ)≤120000000000000000*6^12:=by exact_mod_cast chk
  unfold tailM;rw[←S5_eq]
  apply (div_le_iff₀ (by positivity)).mpr
  exact hc.trans (mul_le_mul_of_nonneg_left hp (by norm_num))
lemma genuine_decay(r c:Bool)(i:Fin 50):
 ∀l:ℤ,l≠0→‖coeff (exteriorActual r c (realRatio i)) l‖≤tailM 8 5/|(l:ℝ)|^12:=by
 obtain ⟨p,u,d,_⟩:=true_parameters i
 rw[←funext (fun x=>exterior_ident r c (realRatio i) x (by linarith))]
 intro l nl
 rw[glued_coeff (exterior_chain r c (realRatio i))]
 exact (exterior_decay r c p.le u d nl).trans_eq (by unfold tailM;rw[mul_pow];ring)
theorem actual_edge_accuracy(r c:Bool)(i:Fin 50)(k:ℤ)(hk:|k|≤125):
 ‖sample (exteriorActual r c (realRatio i)) (BoxFFT.ext_cont _ _ (BoxFFT.inh i)) 1024 k - physCoeff (exteriorActual r c (realRatio i)) k‖ <1/10^16:=by
  apply lt_of_le_of_lt (single_alias _ (genuine_decay r c i) k hk)
  calc 2*tailM 8 5/(11*898^11) ≤ 2*120000000000000000/(11*898^11):=by gcongr;exact crudeM
       _ < 1/10^16:=by norm_num
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
