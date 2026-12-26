import SphericalDesigns.KernelJets
import SphericalDesigns.ZonalLegendre
import SphericalDesigns.Bounds
import Mathlib.Analysis.Calculus.Deriv.Shift
open Polynomial
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
noncomputable section
def realLegendre (n : ℕ) : ℝ[X] := (shReal n).comp (C (-1/2)*X+C (1/2))

lemma map_realLegendre (n : ℕ) : (realLegendre n).map Complex.ofRealHom = legendre n := by
  unfold realLegendre shReal legendre
  rw [Polynomial.map_comp,Polynomial.map_map]
  have e : Complex.ofRealHom.comp (Int.castRingHom ℝ) = Int.castRingHom ℂ := Subsingleton.elim _ _
  rw [e]
  simp

lemma evalOne_real_map (p : ℝ[X]) : (p.map Complex.ofRealHom).eval 1 = ((p.eval 1:ℝ):ℂ) := by
  simpa [eval_map] using (eval₂_at_apply (p:=p) (f:=Complex.ofRealHom) (1:ℝ))

lemma realLegendre_first (n : ℕ) :
    (realLegendre n).derivative.eval 1 = (n:ℝ)*(n+1)/2 := by
  have h := legendre_jet_one n
  rw [←map_realLegendre,derivative_map,evalOne_real_map] at h
  apply Complex.ofReal_injective
  push_cast
  exact h

lemma realLegendre_second (n : ℕ) :
    (realLegendre n).derivative.derivative.eval 1 = (n:ℝ)*(n-1)*(n+1)*(n+2)/8 := by
  have h := legendre_jet_two n
  rw [←map_realLegendre,derivative_map,derivative_map,evalOne_real_map] at h
  apply Complex.ofReal_injective
  push_cast
  exact h

def along (p : ℝ[X]) (x : ℝ) : ℝ := p.eval (Real.cos x)
def d1 (p : ℝ[X]) (x : ℝ) : ℝ := -Real.sin x * along p.derivative x
def d2 (p : ℝ[X]) (x : ℝ) : ℝ := -Real.cos x * along p.derivative x + Real.sin x ^ 2 * along p.derivative.derivative x
def d3 (p : ℝ[X]) (x : ℝ) : ℝ := Real.sin x*along p.derivative x +3*(Real.sin x*Real.cos x)*along p.derivative.derivative x-Real.sin x^3*along p.derivative.derivative.derivative x

lemma alongD (p : ℝ[X]) (x : ℝ) : HasDerivAt (along p) (d1 p x) x := by
  simpa [along,d1,Function.comp_def,mul_comm] using (p.hasDerivAt (Real.cos x)).comp x (Real.hasDerivAt_cos x)

lemma d1D (p : ℝ[X]) (x : ℝ) : HasDerivAt (d1 p) (d2 p x) x := by
  convert (Real.hasDerivAt_sin x).neg.mul (alongD p.derivative x) using 1 <;> simp only [d1,d2,Pi.neg_apply,Pi.pow_apply] <;> ring

lemma d2D (p : ℝ[X]) (x : ℝ) : HasDerivAt (d2 p) (d3 p x) x := by
  convert (((Real.hasDerivAt_cos x).neg.mul (alongD p.derivative x)).add
    (((Real.hasDerivAt_sin x).pow 2).mul (alongD p.derivative.derivative x))) using 1 <;>
    simp only [d1,d2,d3,Pi.neg_apply,Pi.pow_apply] <;> norm_num <;> ring

lemma d3Dzero (p : ℝ[X]) : HasDerivAt (d3 p) (p.derivative.eval 1 + 3*p.derivative.derivative.eval 1) 0 := by
  have hs := Real.hasDerivAt_sin (0:ℝ)
  have hc := Real.hasDerivAt_cos (0:ℝ)
  have h := ((hs.mul (alongD p.derivative 0)).add (((hs.mul hc).const_mul 3).mul
    (alongD p.derivative.derivative 0))).sub ((hs.pow 3).mul (alongD p.derivative.derivative.derivative 0))
  convert h using 1 <;> simp [d3,d1,along] <;> ring

def mixed22 (f : ℝ → ℝ → ℝ) : ℝ := deriv (deriv (fun s => deriv (deriv (f s)) 0)) 0

lemma twice_v (p : ℝ[X]) (s : ℝ) : deriv (deriv (fun v => along p (s-v))) 0 = d2 p s := by
  have h1 : deriv (fun v => along p (s-v)) = fun v => - d1 p (s-v) :=
    funext fun v => ((alongD p _).comp_const_sub s v).deriv
  rw [h1]
  simpa using (((d1D p (s-0)).comp_const_sub s 0).neg.deriv)

/-- Actual twice-in-each-variable directional derivative of the geodesic
Legendre addition kernel, not a replacement polynomial value. -/
theorem kernel_mixed (l : ℕ) :
    mixed22 (fun s v => (2*(l:ℝ)+1) * along (realLegendre l) (s-v)) =
    (2*(l:ℝ)+1)*(l*(l+1))*(3*(l*(l+1))-2)/8 := by
  let a : ℝ := 2*(l:ℝ)+1
  let p := realLegendre l
  have hv : (fun s : ℝ => deriv (deriv (fun v => a*along p (s-v))) 0) =
      fun s => a*d2 p s := by
    funext s
    rw [show deriv (fun v => a*along p (s-v)) = fun v => a*deriv (fun v => along p (s-v)) v
       by funext v;exact (((alongD p _).comp_const_sub s v).differentiableAt.const_mul a).hasDerivAt.deriv.trans (by
            rw [deriv_const_mul _ ((alongD p _).comp_const_sub s v).differentiableAt])]
    have hh : DifferentiableAt ℝ (deriv (fun v => along p (s-v))) 0 := by
      rw [show deriv (fun v => along p (s-v))=fun v => -(d1 p (s-v)) by
        funext v;exact ((alongD p _).comp_const_sub s v).deriv]
      exact ((d1D p _).comp_const_sub s 0).neg.differentiableAt
    rw [deriv_const_mul _ hh,twice_v]
  change deriv (deriv (fun s : ℝ => deriv (deriv (fun v => a*along p (s-v))) 0)) 0 = _
  rw [hv,show deriv (fun s => a*d2 p s) = fun s => a*d3 p s by
    funext s;exact ((d2D p s).const_mul a).deriv]
  rw [((d3Dzero p).const_mul a).deriv]
  dsimp [p,a]
  rw [realLegendre_first,realLegendre_second]; ring
/-- The complete sum of mixed derivatives of the actual kernels, after the
paper's degree and spatial normalizations, is strictly below 3/16. -/
theorem true_scaled_hessian_bound (t : ℕ) :
    (∑ i ∈ Finset.range t, mixed22 (fun s v => (2*((i+1:ℕ):ℝ)+1)*
       along (realLegendre (i+1)) (s-v)) /
       (((i:ℝ)+1)*((i:ℝ)+2)*((t:ℝ)+1)^4)) < 3/16 := by
  have reduce (i : ℕ) : mixed22 (fun s v => (2*((i+1:ℕ):ℝ)+1)*
       along (realLegendre (i+1)) (s-v)) /
       (((i:ℝ)+1)*((i:ℝ)+2)*((t:ℝ)+1)^4) =
       (2*(i+1:ℝ)+1)*(3*(i+1)*(i+2)-2)/(8*((t:ℝ)+1)^4) := by
    rw [kernel_mixed];push_cast
    field_simp <;> ring
  simp_rw [reduce];rw [←Finset.sum_div]
  exact scaled_hessian_sum_bound t
end
end SphericalDesigns.Polar
