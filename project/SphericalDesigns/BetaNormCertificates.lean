import SphericalDesigns.BetaDensityNorms
namespace SphericalDesigns.Construction.Latitude.Beta
open Real Finset MeasureTheory Set
noncomputable section
set_option maxHeartbeats 3000000
set_option maxRecDepth 60000
def gammaNumer : ℕ→ℕ
  | 0=>1667415
  | 1=>114485795
  | 2=>13340885498
  | 3=>1965501497698
  | 4=>335404638492888
  | 5=>63516055985753760
  | 6=>13016917970679044434
  | 7=>2841944284236899466483
  | 8=>655145872641126630994804
  | 9=>159350008880431783195266220
  | 10=>41675435121726662910229725698
  | 11=>13504384425861516047420376590029
  | _=>0
def gammaUpper (j:ℕ):ℚ:=(gammaNumer j:ℚ)/1000000
theorem norm_arithmetic :∀j:Fin 12,0<gammaUpper j ∧
    10^(2*j.val)*squareNorm j≤(gammaUpper j)^2:=by decide +kernel

theorem blend_interior (j:ℕ){x:ℝ}(lo: -(1/20)<x)(hi:x<1/20):
    iteratedDeriv (j+1) blend x=10^(j+1)*jet j (10*x+1/2):=by
  let g:=fun x:ℝ=>pref (x+1/2)
  have h:EqOn blend (fun x:ℝ=>g (10*x)) (Ioo (-(1/20):ℝ) (1/20)):=by
    intro y hy;change step _=pref _;exact step_middle (by linarith[hy.1]) (by linarith[hy.2])
  rw[h.iteratedDeriv_of_isOpen isOpen_Ioo (j+1) (show x∈Set.Ioo _ _ from ⟨lo,hi⟩)]
  have gd:ContDiff ℝ (j+1:ℕ) g:=by unfold g pref Q;fun_prop
  rw[iteratedDeriv_comp_const_mul gd]
  dsimp only[g];rw[iteratedDeriv_comp_add_const,iteratedDeriv_succ',show deriv pref=betaDensity from funext (fun t=>(pref_deriv t).deriv),true_jet]

theorem true_gamma (j:Fin 12):
    (∫x in (-(1/20):ℝ)..1/20,|iteratedDeriv (j.val+1) blend x|)≤(gammaUpper j:ℝ):=by
  have pe:∀ᵐx ∂(volume:Measure ℝ),x≠1/20:=by rw[ae_iff];simp
  have eq: (∫x in (-(1/20):ℝ)..1/20,|iteratedDeriv (j.val+1) blend x|)=
       10^j.val*(∫t in (0:ℝ)..1,|jet j t|):=by
    calc
      _ = ∫x in (-(1/20):ℝ)..1/20,10^(j.val+1)*|jet j (10*x+1/2)|:=by
        apply intervalIntegral.integral_congr_ae;filter_upwards[pe] with x xne hx
        rw[uIoc_of_le (by norm_num : (-(1/20):ℝ)≤1/20)] at hx
        rw[blend_interior j hx.1 (lt_of_le_of_ne hx.2 xne),abs_mul,abs_of_pos (by positivity:0<(10:ℝ)^(j.val+1))]
      _ = _ :=by
        rw[intervalIntegral.integral_const_mul,intervalIntegral.integral_comp_mul_add
          (fun t:ℝ=>|jet j t|) (by norm_num : (10:ℝ)≠0) (1/2:ℝ)]
        norm_num only[show 10*(-(1/20):ℝ)+1/2=0 by norm_num,show 10*(1/20:ℝ)+1/2=1 by norm_num,
          smul_eq_mul,pow_succ];ring
  obtain ⟨gp,gs⟩:=norm_arithmetic j
  have gp':0<(gammaUpper j:ℝ):=by exact_mod_cast gp
  have gs':(10:ℝ)^(2*j.val)*(squareNorm j:ℝ)≤(gammaUpper j:ℝ)^2:=by exact_mod_cast gs
  have pp:0<(10:ℝ)^j.val:=by positivity
  have r: (squareNorm j:ℝ)≤((gammaUpper j:ℝ)/(10:ℝ)^j.val)^2:=by
    rw[div_pow,le_div_iff₀ (by positivity),←pow_mul];simpa[mul_comm] using gs'
  rw[eq]
  have le:=abs_integral j (div_pos gp' pp) r
  have u:=mul_le_mul_of_nonneg_left le pp.le
  simpa only[mul_div_cancel₀ _ (ne_of_gt pp)] using u

end
end SphericalDesigns.Construction.Latitude.Beta
