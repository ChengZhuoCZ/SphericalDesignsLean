import SphericalDesigns.GeodesicKernel
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section
/-- Differentiate a genuine finite-dimensional feature Gram kernel twice in
each argument, to obtain the sum of squared second directional derivatives
of the features. Does not assume a bound on any individual derivative. -/
theorem mixed22_gram {d : ℕ} (f g h : Fin d → ℝ → ℝ)
    (hg : ∀ i s, HasDerivAt (f i) (g i s) s)
    (hh : ∀ i s, HasDerivAt (g i) (h i s) s) :
    mixed22 (fun s v => ∑ i, f i s * f i v) = ∑ i, (h i 0)^2 := by
  have vv (s : ℝ) : deriv (deriv (fun v => ∑ i, f i s * f i v)) 0 =
      ∑ i, f i s*h i 0 := by
    rw [show deriv (fun v => ∑ i, f i s*f i v) = fun v => ∑ i, f i s*g i v by
      funext v; exact (HasDerivAt.fun_sum fun i _ => (hg i v).const_mul (f i s)).deriv]
    exact (HasDerivAt.fun_sum fun i _ => (hh i 0).const_mul (f i s)).deriv
  unfold mixed22
  simp_rw [vv]
  rw [show deriv (fun s => ∑ i, f i s*h i 0) = fun s => ∑ i, g i s*h i 0 by
    funext s; exact (HasDerivAt.fun_sum fun i _ => (hg i s).mul_const (h i 0)).deriv]
  simpa only [sq] using (HasDerivAt.fun_sum (u:=Finset.univ) fun i _ => (hh i 0).mul_const (h i 0)).deriv

/-- The only extra identity needed to go from the proven polynomial kernel
derivative to degree-l feature Hessian length is the actual addition formula
in the particular feature basis. -/
theorem degree_hessian_of_addition {l d : ℕ} (f g h : Fin d → ℝ → ℝ)
    (hg : ∀ i s, HasDerivAt (f i) (g i s) s) (hh : ∀ i s, HasDerivAt (g i) (h i s) s)
    (kernel : ∀ s v, (∑ i, f i s*f i v) = (2*(l:ℝ)+1)*along (realLegendre l) (s-v)) :
    (∑ i, (h i 0)^2) = (2*(l:ℝ)+1)*(l*(l+1))*(3*(l*(l+1))-2)/8 := by
  rw [←mixed22_gram f g h hg hh, show (fun s v => ∑ i, f i s*f i v)=_ from funext fun s => funext (kernel s)]
  exact kernel_mixed l
end
end SphericalDesigns.Polar
