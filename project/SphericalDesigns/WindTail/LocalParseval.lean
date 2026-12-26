import SphericalDesigns.WindTail.LocalProfile
namespace SphericalDesigns.Construction.Window
open Real Set Finset MeasureTheory Sampling MeridianFourier
noncomputable section
set_option maxHeartbeats 1050000
private lemma crop_of_vanish {E:Type*}[NormedAddCommGroup E][NormedSpace ℝ E]
 {a b:ℝ}(ab:a≤b)(g:ℝ→E)(spt:Function.support g⊆Ioc (-a) a):
 (∫x in -a..a,g x)=∫x in -b..b,g x:=by
 rw[intervalIntegral.integral_eq_integral_of_support_subset spt,
    intervalIntegral.integral_eq_integral_of_support_subset (spt.trans (Ioc_subset_Ioc (neg_le_neg ab) ab))]
lemma spectrum_crop {a b:ℝ}(p:0<a)(ab:a≤b){F:ℝ→ℂ}(spt:∀x,a≤|x|→F x=0)(y:ℝ):
 packet a F y=packet b F y ∧ (∫x in -a..a,‖F x‖^2)=∫x in -b..b,‖F x‖^2:=by
 have s(x:ℝ)(ne:F x≠0):x∈Ioc (-a) a:=by
   have v: |x|<a:=lt_of_not_ge (fun h=>ne (spt x h))
   exact ⟨(abs_lt.mp v).1,(abs_lt.mp v).2.le⟩
 constructor
 · apply crop_of_vanish ab (osc F y)
   intro x hx; apply s x; intro fx; exact hx (by simp[osc,fx])
 · apply crop_of_vanish ab (fun x=>‖F x‖^2)
   intro x hx; apply s x; intro fx; exact hx (by simp[fx])
theorem actual_plancherel {a:ℝ}(p:0<a)(F:ℝ→ℂ)(cf:Continuous F)(spt:∀x,a≤|x|→F x=0)
 (integ:Integrable fun y=>‖packet a F y‖^2):
 (∫y:ℝ,‖packet a F y‖^2)=(2*π)*(∫x in -a..a,‖F x‖^2):=by
 have ab:a≤2*a:=by linarith
 have e:=spectrum_crop p ab spt
 let B:=2*a
 have pp:0<B:=by dsimp[B];positivity
 have ss(z:ℝ)(v:z∈Icc (0:ℝ) B):F z=0 ∨ F (z-B)=0:=by
  by_cases h:a≤z
  · exact Or.inl (spt _ (h.trans (le_abs_self _)))
  · right;apply spt;rw[abs_of_nonpos (sub_nonpos.mpr v.2)];dsimp[B];linarith only[lt_of_not_ge h]
 have h:=packet_plancherel pp F cf (spt _ (by rw[abs_neg,abs_of_pos pp];exact ab)) (spt _ (by rw[abs_of_pos pp];exact ab)) ss
   (integ.congr (Filter.Eventually.of_forall fun y=>congrArg (fun z:ℂ=>‖z‖^2) (e y).1))
 rw[←(e 0).2] at h
 calc _=∫y:ℝ,‖packet B F y‖^2:=integral_congr_ae (Filter.Eventually.of_forall fun y=>congrArg (fun z:ℂ=>‖z‖^2) (e y).1)
      _=_:=h
lemma profile_bounded (b:Bool)(L n:ℕ)(A:ℕ→ℝ)(y:ℝ):|profile b L n A y|≤∑j∈range n,|A j|:=by
 unfold profile
 refine (abs_sum_le_sum_abs ..).trans (sum_le_sum ?_)
 intro j _;rw[abs_mul];apply mul_le_of_le_one_right (abs_nonneg _)
 cases b;exact abs_cos_le_one _;exact abs_sin_le_one _
theorem physical_plancherel {a:ℝ}(support:1+speed≤a)(b:Bool){L n:ℕ}(hl:0<L)(nL:n≤L)(A:ℕ→ℝ)(z:ℝ):
 let F:=spectralProfile b L n A z
 (∫y:ℝ,(profile b L n A y)^2*(K (y-z))^2)=(2*π)*(∫x in -a..a,‖F x‖^2):=by
 let F:=spectralProfile b L n A z
 have p:0<a:=by unfold speed at support;linarith only[support]
 have spt:=spectral_support support b hl nL A z
 have eq(y:ℝ):‖packet a F y‖^2=(profile b L n A y)^2*(K (y-z))^2:=by
   rw[show packet a F y= _ from windowed_profile support b hl nL A z y,norm_mul,mul_pow]
   simp only[Complex.norm_real,Real.norm_eq_abs,sq_abs]
 have rc:Continuous (fun y=>(profile b L n A y)^2*(K (y-z))^2):=((cont_profile ..).pow 2).mul ((K_continuous.comp (continuous_id.sub continuous_const)).pow 2)
 let C:=∑j∈range n,|A j|
 have bound:Integrable (fun y:ℝ=>C^2*(K (y-z))^2):=(window_K_integrable.comp_sub_right z).const_mul _
 have integ:Integrable (fun y:ℝ=>(profile b L n A y)^2*(K (y-z))^2):=by
  apply bound.mono' rc.aestronglyMeasurable
  apply Filter.Eventually.of_forall;intro y
  rw[Real.norm_of_nonneg (by positivity)]
  exact mul_le_mul_of_nonneg_right (by have H:=profile_bounded b L n A y;change _≤C at H;nlinarith only[sq_abs (profile b L n A y), mul_self_le_mul_self (abs_nonneg _) H]) (sq_nonneg _)
 have G:=actual_plancherel p F (spectral_cont ..) spt (by simpa only[eq] using integ)
 simpa only[eq] using G
#print axioms physical_plancherel
end
end SphericalDesigns.Construction.Window
