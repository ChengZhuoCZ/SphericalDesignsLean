import SphericalDesigns.LatitudeDC.Probe125
import SphericalDesigns.LatitudeDC.Probe899
import SphericalDesigns.LatitudeExteriorTailNumber
namespace SphericalDesigns.Construction.BoxFFT.DC
open Real Complex SphereCert.Support Latitude.Kernel
noncomputable section
def f950:=exteriorActual true true (Operator.realRatio 0)
theorem asymmetric_edges :
  294/10^14 < (Operator.physCoeff f950 125).re ∧
  (Operator.physCoeff f950 125).re < 311/10^14 ∧
  170/10^14 < (Operator.physCoeff f950 (-125)).re ∧
  (Operator.physCoeff f950 (-125)).re < 187/10^14 :=by
 let g:Continuous f950:=ext_cont _ _ (inh 0)
 have hs : Operator.sample f950 g 1024 (-125) = Operator.sample f950 g 1024 899 :=
   Operator.sample_mod g (Operator.absolute (Operator.genuine_decay true true 0)) (by decide)
 have hp:=actual125.1;have hn:=actual899.1
 change _ ≤ (B:ℝ)*(Operator.sample f950 g 1024 125).re ∧ (B:ℝ)*(Operator.sample f950 g 1024 125).re ≤ _ at hp
 change _ ≤ (B:ℝ)*(Operator.sample f950 g 1024 899).re ∧ (B:ℝ)*(Operator.sample f950 g 1024 899).re ≤ _ at hn
 have ap:=Operator.actual_edge_accuracy true true 0 125 (by decide)
 have an:=Operator.actual_edge_accuracy true true 0 (-125) (by decide)
 change ‖Operator.sample f950 g 1024 _-Operator.physCoeff f950 _‖ < _ at ap an
 have p:=(Complex.abs_re_le_norm _).trans_lt ap
 have n:=(Complex.abs_re_le_norm _).trans_lt an
 rw[Complex.sub_re] at p n
 rw[←hs] at hn
 norm_num [bound125,bound899,B,precision] at hp hn
 rcases abs_lt.mp p with ⟨p₁,p₂⟩
 rcases abs_lt.mp n with ⟨n₁,n₂⟩
 obtain ⟨lp,up⟩:=hp;obtain ⟨ln,un⟩:=hn
 refine ⟨?_,?_,?_,?_⟩ <;> norm_num at p₁ p₂ n₁ n₂ ⊢ <;> linarith only[lp,up,ln,un,p₁,p₂,n₁,n₂]
end
end SphericalDesigns.Construction.BoxFFT.DC
