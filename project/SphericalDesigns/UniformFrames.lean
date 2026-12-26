import SphericalDesigns.SpectralFrames
namespace SphericalDesigns.Construction.Sampling
noncomputable section
open Real Set MeasureTheory

/-- Restricting to continuous Fourier densities which vanish at ±a suffices
for each localized trigonometric polynomial employed in the proof. -/
lemma folded_endpoints (a τ:ℝ){F:ℝ→ℂ}(hl:F (-a)=0)(hr:F a=0):
    folded a τ F 0=folded a τ F a:=by simp [folded,osc,hl,hr]
def samples (a τ:ℝ)(F:ℝ→ℂ):ℝ:=∑' j:ℤ,‖packet a F (τ-2*π/a*j)‖^2

lemma single_lattice_energy {a:ℝ}(ha:0<a)(τ:ℝ)(F:ℝ→ℂ)(hf:Continuous F)(hl:F (-a)=0)(hr:F a=0):
    samples a τ F=a*(∫x in 0..a,‖folded a τ F x‖^2):=by
  have p:=interval_parseval ha (folded a τ F) (folded_cont hf a τ) (folded_endpoints a τ hl hr)
  simp_rw[coefficient_sample ha F hf, norm_smul,Real.norm_eq_abs,abs_of_pos (one_div_pos.mpr ha),mul_pow] at p
  rw[tsum_mul_left] at p
  change (1/a)^2*samples a τ F = (1/a)*_ at p
  field_simp at p;exact p

lemma fold_norm (a τ x:ℝ)(F:ℝ→ℂ):
    ‖folded a τ F x‖=‖F x+phase (-a*τ)*F (x-a)‖:=by
  have hf:folded a τ F x=phase (x*τ)*(F x+phase (-a*τ)*F (x-a)):=by
    rw[folded,osc,osc,show (x-a)*τ=x*τ+ -a*τ by ring,phase_add];ring
  rw[hf,norm_mul,phase_norm,one_mul]

lemma pair_integrand (a τ x:ℝ)(F:ℝ→ℂ):
    (‖folded a (τ-1/2) F x‖^2+‖folded a (τ+1/2) F x‖^2)/2=
      samplePair (a/2) (F x) (phase (-a*τ)*F (x-a)):=by
  rw[fold_norm,fold_norm,samplePair,
    show -a*(τ-1/2)=a/2+ -a*τ by ring,
    show -a*(τ+1/2)= -(a/2)+ -a*τ by ring,
    phase_add,phase_add,phase_cis (a/2), phase_cis (-(a/2)),mul_assoc,mul_assoc]

theorem folded_bounds {a:ℝ}(lo:(661/1250:ℝ)≤a/2)(hi:a/2≤π/2)(τ x:ℝ)(F:ℝ→ℂ):
    let R:ℝ:=‖F x‖^2+‖F (x-a)‖^2
    let Q:ℝ:=(‖folded a (τ-1/2) F x‖^2+‖folded a (τ+1/2) F x‖^2)/2
    (1-Real.cos (661/1250:ℝ))*R≤Q ∧ Q≤2*R:=by
  dsimp only
  rw[pair_integrand]
  have h:=uniform_fiber (a/2) (F x) (phase (-a*τ)*F (x-a)) lo hi
  simpa only [norm_mul,phase_norm,one_mul] using h

/-- The whole-line ideal-lattice estimate p.18 for a continuous compact
frequency packet: the samples are actual un-normalized inverse-Fourier
integrals. With the unitary packet (= packet / √(2π)) the prefactor here
is exactly h/2 = π/a. Each lattice is enumerated in the reversed order. -/
theorem two_lattice_sampling {a:ℝ}(lo:(661/1250:ℝ)≤a/2)(hi:a/2≤π/2)(τ:ℝ)
    (F:ℝ→ℂ)(hf:Continuous F)(hl:F (-a)=0)(hr:F a=0):
    let E:=∫x in -a..a,‖F x‖^2
    let Q:=(samples a (τ-1/2) F+samples a (τ+1/2) F)/(2*a)
    (1-Real.cos (661/1250:ℝ))*E≤Q ∧ Q≤2*E:=by
  have ha:0<a:=by linarith
  let R:=fun x=>‖F x‖^2+‖F (x-a)‖^2
  let q:=fun x=>(‖folded a (τ-1/2) F x‖^2+‖folded a (τ+1/2) F x‖^2)/2
  have cR:Continuous R:=by dsimp[R];fun_prop
  have f₁:=folded_cont hf a (τ-1/2)
  have f₂:=folded_cont hf a (τ+1/2)
  have cq:Continuous q:=by dsimp[q];fun_prop
  have intR:(∫x in 0..a,R x)=∫x in -a..a,‖F x‖^2:=by
    dsimp[R]
    have h1:IntervalIntegrable (fun x=>‖F x‖^2) volume 0 a:=(hf.norm.pow 2).intervalIntegrable ..
    have h2:IntervalIntegrable (fun x=>‖F (x-a)‖^2) volume 0 a:=((hf.norm.pow 2).comp (continuous_id.sub continuous_const)).intervalIntegrable ..
    rw[intervalIntegral.integral_add h1 h2,
      intervalIntegral.integral_comp_sub_right (fun x=>‖F x‖^2),zero_sub,sub_self,add_comm]
    exact intervalIntegral.integral_add_adjacent_intervals ((hf.norm.pow 2).intervalIntegrable ..) ((hf.norm.pow 2).intervalIntegrable ..)
  have intQ:(∫x in 0..a,q x)=(samples a (τ-1/2) F+samples a (τ+1/2) F)/(2*a):=by
    dsimp[q]
    rw [intervalIntegral.integral_div,intervalIntegral.integral_add ((f₁.norm.pow 2).intervalIntegrable ..) ((f₂.norm.pow 2).intervalIntegrable ..),
      single_lattice_energy ha _ _ hf hl hr,single_lattice_energy ha _ _ hf hl hr]
    field_simp
  have inta (k:ℝ):(∫x in 0..a,k*R x)=k*(∫x in -a..a,‖F x‖^2):=by rw[intervalIntegral.integral_const_mul,intR]
  dsimp only;rw[←intQ,←inta,←inta]
  constructor
  · exact intervalIntegral.integral_mono_on ha.le ((continuous_const.mul cR).intervalIntegrable ..) (cq.intervalIntegrable ..)
      (fun x _=>(folded_bounds lo hi τ x F).1)
  · exact intervalIntegral.integral_mono_on ha.le (cq.intervalIntegrable ..) ((continuous_const.mul cR).intervalIntegrable ..)
      (fun x _=>(folded_bounds lo hi τ x F).2)
end
end SphericalDesigns.Construction.Sampling
