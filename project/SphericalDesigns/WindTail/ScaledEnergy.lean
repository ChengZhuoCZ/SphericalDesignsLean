import SphericalDesigns.WindTail.NativeJets
import SphericalDesigns.WindCells.Sites
namespace SphericalDesigns.Mask.Tail
open Real MeasureTheory Finset SphericalDesigns.Polar Coefficients
open scoped Interval
noncomputable section
set_option maxHeartbeats 850000
def scaledField(L:ℕ)(f:ℝ→ℝ)(y:ℝ):ℝ:=f (y/L)/L
lemma scaled_der {L:ℕ}{f:ℝ→ℝ}{d y:ℝ}(D:HasDerivAt f d (y/L)):
 HasDerivAt (scaledField L f) (d/(L:ℝ)^2) y:=by
 have h:=(D.comp y ((hasDerivAt_id y).div_const (L:ℝ))).div_const (L:ℝ)
 convert h using 1 <;> first | rfl | ring
lemma scaled_integral {L:ℕ}(lp:0<L)(f:ℝ→ℝ)(c:ℝ):
 (∫y in (0:ℝ)..(π*L),wScale L y*(c*f (y/L)))=
 ((L:ℝ)^2*c)*(∫t in (0:ℝ)..π,sin t*f t):=by
 have l0:(L:ℝ)≠0:=by exact_mod_cast lp.ne'
 have I:=intervalIntegral.integral_comp_div (fun t=>sin t*f t) (a:=(0:ℝ)) (b:=π*L) l0
 rw[zero_div,mul_div_cancel_right₀ _ l0,smul_eq_mul] at I
 simp_rw[show ∀y,wScale L y*(c*f (y/L))=((L:ℝ)*c)*(sin (y/L)*f (y/L)) by intro;unfold wScale;ring]
 rw[intervalIntegral.integral_const_mul,I];ring
/-- Normalization in the negative-half sample estimate: both meridional
and east gradients are divided by L, y=Lθ, and original area is L sinθ dy. -/
theorem scaled_derivative_energy {r k L:ℕ}(top:r+2+k<L)(a:Fin (k+1)→ℝ):
 (∫y in (0:ℝ)..(π*L),wScale L y*
  ((deriv (scaledField L (Nsum r k a)) y)^2+(deriv (scaledField L (Esum r k a)) y)^2))≤2*∑i,(a i)^2:=by
 have lp:0<L:=by omega
 have l0:(L:ℝ)≠0:=by exact_mod_cast lp.ne'
 let J:=fun y=>(deriv (Nsum r k a) y)^2+(deriv (Esum r k a) y)^2
 have eq(y:ℝ):
  (deriv (scaledField L (Nsum r k a)) y)^2+(deriv (scaledField L (Esum r k a)) y)^2=
  (1/(L:ℝ)^4)*J (y/L):=by
   obtain ⟨n,e⟩:=native_jets r k a (y/L)
   rw[(scaled_der (L:=L) n).deriv,(scaled_der (L:=L) e).deriv]
   dsimp[J];rw[n.deriv,e.deriv];ring
 simp_rw[eq]
 rw[scaled_integral lp]
 have H:=native_derivative_energy top a
 change (∫t in (0:ℝ)..π,sin t*J t)≤_ at H
 have U:=mul_le_mul_of_nonneg_left H (show 0≤(L:ℝ)^2*(1/(L:ℝ)^4) by positivity)
 exact U.trans_eq (by field_simp <;> ring)
#print axioms scaled_derivative_energy
end
end SphericalDesigns.Mask.Tail
