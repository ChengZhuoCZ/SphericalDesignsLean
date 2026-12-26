import SphericalDesigns.LatitudeOperatorSampling
import SphericalDesigns.TransitionMassPhysical
namespace SphericalDesigns.Construction.Latitude.Kernel.Operator
open Real Complex Set Finset
noncomputable section
set_option maxHeartbeats 1400000
/-- Error assertion with the manuscript's G, not an arbitrary extension or
unrealized family of jets. The transform is the actual 1024 sample sum. -/
def Accurate (f:ℝ→ℂ)(M:ℝ):Prop:=
  ∃hf:Continuous f,∀(x:ℤ→ℂ)(B:ℝ), (∀k,‖x k‖≤B) →
    ‖(∑'k:ℤ,coeff f k*x k)-∑k∈retained 125,sample f hf 1024 (-k)*x k‖≤
    (2*M/(11*124^11)+2*M/(11*511^11))*B
theorem mass_accurate (s:Bool){a h:ℝ}(ap:0<a)(a1:a≤106/100)(hp:0≤h)(hu:h≤6)(dd:1/2<Real.sin (a/2)):
   Accurate (fun u=>component s (pairAt a u (massSource a h))) (tailM 24 (15/2)):=by
  rw[←funext (mass_ident s ap h)];refine ⟨cont_jet (mass_chain s a h) 0,?_⟩
  intro x B hx
  exact from_jets (mass_chain s a h) (by norm_num) (by norm_num) (fun _ _ k=>mass_bound s ap.le a1 hp hu dd k _) x hx
theorem exterior_accurate (r c:Bool){a:ℝ}(ap:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)):
    Accurate (exteriorActual r c a) (tailM 8 5):=by
  rw[←funext (fun u=>exterior_ident r c a u (by linarith))];refine ⟨cont_jet (exterior_chain r c a) 0,?_⟩
  intro x B hx
  exact from_jets (exterior_chain r c a) (by norm_num) (by norm_num) (fun _ _ k=>exterior_bound r c ap a1 dd k _) x hx
/-- The pole-spacing restrictions checked using the actual period and nearest odd frequency. -/
def realRatio (i:Fin 50):ℝ:=(Transition.Mass.frequency (Transition.Mass.period i):ℝ)/(Transition.Mass.period i:ℝ)
theorem uniform_spacing {h:ℝ}(lo:5929/1000≤h)(hi:h≤5941/1000):
  let a:=2*π/h
  0<a ∧ a≤106/100 ∧ 1/2<Real.sin (a/2) ∧ 1<a*(1-1/20):=by
  have hp:0<h:=by linarith
  have a0:0<2*π/h:=by positivity
  have a1:2*π/h≤106/100:=(div_le_iff₀ hp).mpr (by linarith[pi_lt_d6])
  have half:2*π/h/2=π/h:=by ring
  refine ⟨a0,a1,?_,?_⟩
  · rw[half,←Real.sin_pi_div_six]
    apply sin_lt_sin_of_lt_of_le_pi_div_two (by linarith[pi_pos]) ((div_le_iff₀ hp).mpr ?_) ((lt_div_iff₀ hp).mpr ?_)
    · nlinarith only[lo,pi_pos,mul_le_mul_of_nonneg_left lo pi_pos.le]
    · nlinarith only[hi,pi_pos,mul_le_mul_of_nonneg_left hi pi_pos.le]
  · have t:20/19<2*π/h:=(lt_div_iff₀ hp).mpr (by linarith[pi_gt_d6]);linarith
theorem true_parameters (i:Fin 50): 0<realRatio i ∧ realRatio i≤106/100 ∧
   1/2<Real.sin (realRatio i/2) ∧ 1<realRatio i*(1-1/20) ∧
   0≤Transition.Geom.spacing i ∧ Transition.Geom.spacing i≤6:=by
  have props:=Transition.Geom.spacing_range i
  norm_num [Transition.Geom.minH,Transition.Geom.maxH] at props
  have Lp:(0:ℝ)<Transition.Mass.period i:=by unfold Transition.Mass.period;positivity
  have Mp:(0:ℝ)<Transition.Mass.frequency (Transition.Mass.period i):=by unfold Transition.Mass.frequency;positivity
  have eq:2*π/Transition.Geom.spacing i=realRatio i:=by unfold Transition.Geom.spacing realRatio;field_simp [pi_ne_zero,Mp.ne',Lp.ne']
  have z:=uniform_spacing props.1 props.2;dsimp only at z;rw[eq] at z
  exact ⟨z.1,z.2.1,z.2.2.1,z.2.2.2,by linarith[props.1],by linarith[props.2]⟩
theorem all_transition_transfers (i:Fin 50):
    (∀s:Bool, Accurate (fun u=>component s (pairAt (realRatio i) u (massSource (realRatio i) (Transition.Geom.spacing i)))) (tailM 24 (15/2))) ∧
    (∀r c:Bool, Accurate (exteriorActual r c (realRatio i)) (tailM 8 5)):=by
  obtain ⟨ap,au,dd,_,hp,hu⟩:=true_parameters i
  exact ⟨fun s=>mass_accurate s ap au hp hu dd,fun r c=>exterior_accurate r c ap.le au dd⟩
end
end SphericalDesigns.Construction.Latitude.Kernel.Operator
