import SphericalDesigns.WindTail.ScaledEnergy
import SphericalDesigns.WindTail.PhysicalTail
namespace SphericalDesigns.Mask.Tail
open Real Finset Set MeasureTheory Coefficients SphericalDesigns.Polar
open scoped Interval
noncomputable section
set_option maxHeartbeats 1000000
theorem real_gradient_energy (r k:ℕ)(a:Fin (k+1)→ℝ):
 (∫t in (0:ℝ)..π,sin t*((Nsum r k a t)^2+(Esum r k a t)^2))=2*∑i,(a i)^2:=by
 rw[←gradient_energy (r+1) k a,←projection_integral _ (gradDensity_cont ..)]
 apply intervalIntegral.integral_congr
 intro t ht
 dsimp only
 by_cases h:sin t=0
 · rw[h,zero_mul,zero_mul]
 · rw[gradDensity_eval (r+1) k a t h]
   rfl
theorem scaled_field_energy {r k L:ℕ}(lp:0<L)(a:Fin (k+1)→ℝ):
 (∫y in (0:ℝ)..(π*L),wScale L y*((scaledField L (Nsum r k a) y)^2+
  (scaledField L (Esum r k a) y)^2))=2*∑i,(a i)^2:=by
 let J:=fun t=>(Nsum r k a t)^2+(Esum r k a t)^2
 have e(y:ℝ):(scaledField L (Nsum r k a) y)^2+(scaledField L (Esum r k a) y)^2=1/(L:ℝ)^2*J (y/L):=by
   dsimp[scaledField,J];ring
 simp_rw[e]
 rw[scaled_integral lp]
 change _*(∫t in (0:ℝ)..π,sin t*((Nsum r k a t)^2+(Esum r k a t)^2))=_
 rw[real_gradient_energy]
 have l0:(L:ℝ)≠0:=by exact_mod_cast lp.ne'
 field_simp
lemma native_field_cont(r k:ℕ)(a:Fin (k+1)→ℝ):
 Continuous (Nsum r k a) ∧ Continuous (Esum r k a):=by
 exact ⟨continuous_iff_continuousAt.mpr (fun z=>(native_jets r k a z).1.continuousAt),
 continuous_iff_continuousAt.mpr (fun z=>(native_jets r k a z).2.continuousAt)⟩
lemma native_jet_cont(r k:ℕ)(a:Fin (k+1)→ℝ):
 Continuous (deriv (Nsum r k a)) ∧ Continuous (deriv (Esum r k a)):=by
 have en:deriv (Nsum r k a)=modeSum r k a pw:=by funext z;exact (native_jets r k a z).1.deriv
 have ee:deriv (Esum r k a)=(fun z=>(r+2:ℝ)*(modeSum r k a ph z-cos z*modeSum r k a pg z)):=by
   funext z;exact (native_jets r k a z).2.deriv
 rw[en,ee]
 obtain ⟨gc,hc,wc⟩:=finite_mode_cont r k a
 exact ⟨wc,continuous_const.mul (hc.sub (continuous_cos.mul gc))⟩
lemma scaled_cont {L:ℕ}{f:ℝ→ℝ}(c:Continuous f):Continuous (scaledField L f):=c.comp (continuous_id.div_const _)|>.div_const _
lemma scaled_jet_cont {L:ℕ}{f:ℝ→ℝ}(c:Continuous (deriv f))(d:Differentiable ℝ f):Continuous (deriv (scaledField L f)):=by
 have e:deriv (scaledField L f)=fun z=>deriv f (z/L)/(L:ℝ)^2:=by funext;exact (scaled_der (L:=L) (d _).hasDerivAt).deriv
 rw[e];fun_prop
#print axioms scaled_field_energy
end
end SphericalDesigns.Mask.Tail
