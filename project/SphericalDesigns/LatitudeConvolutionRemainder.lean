import SphericalDesigns.LatitudeKernelSummation
import SphericalDesigns.LatitudeMotionPowers
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1200000
def convolution (s:Bool)(n:ℕ)(a:ℝ)(g:ℤ→ℂ):ℂ:=
   ∑'l:ℤ,actualCoefficient s n a l*g l
theorem convolution_bound (s:Bool)(n:ℕ){a B:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))
   (g:ℤ→ℂ)(h:∀l,‖g l‖≤B):
   Summable (fun l:ℤ=>‖actualCoefficient s n a l*g l‖) ∧
   ‖convolution s n a g‖≤(Beta.Ahat (n+1):ℝ)*B:=by
  have q:=physical_l1 s n a0 a1 dd
  have bp:0≤B:=(norm_nonneg (g 0)).trans (h 0)
  have comp(l:ℤ):‖actualCoefficient s n a l*g l‖ ≤ ‖actualCoefficient s n a l‖*B:=by
    rw[norm_mul];exact mul_le_mul_of_nonneg_left (h l) (norm_nonneg _)
  have small:=Summable.of_nonneg_of_le (fun _=>norm_nonneg _) comp (q.1.mul_right B)
  refine ⟨small,(norm_tsum_le_tsum_norm small).trans ?_⟩
  apply (small.tsum_le_tsum comp (q.1.mul_right B)).trans
  rw[tsum_mul_right];exact mul_le_mul_of_nonneg_right q.2 bp
def totalConvolution (s:Bool)(a:ℝ)(g:ℕ→ℤ→ℂ):ℂ:=
   ∑'k:ℕ,convolution s (15+k) a (g (16+k))
/-- The joint analytic b≥16 convolution series is absolutely convergent,
and its norm is STRICTLY below 4e-7, for each row at each output site.
This result acts on the true Fourier integral kernel, not an arbitrary
Fourier series; g may depend on both b and the translated source site. -/
theorem complete_tail (s:Bool){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))
    (g:ℕ→ℤ→ℂ)(h:∀b,16≤b→∀l,‖g b l‖≤(Beta.Bhat b:ℝ)/b.factorial):
    Summable (fun k:ℕ=>‖convolution s (15+k) a (g (16+k))‖) ∧ ‖totalConvolution s a g‖<4/10000000:=by
  have d(k:ℕ):‖convolution s (15+k) a (g (16+k))‖≤(Beta.powerTail (16+k):ℝ):=by
    have u:=(convolution_bound s (15+k) a0 a1 dd (g (16+k)) (h (16+k) (by omega))).2
    apply u.trans_eq;rw[show 15+k+1=16+k by omega];unfold Beta.powerTail;push_cast;ring
  have p:=Beta.real_tail
  have sm:=Summable.of_nonneg_of_le (fun _=>norm_nonneg _) d p.1
  exact ⟨sm,((norm_tsum_le_tsum_norm sm).trans (sm.tsum_le_tsum d p.1)).trans_lt p.2⟩
/-- A true source bound can be assembled from independent nonlinear, split,
and geometric motion terms, with no cancellation between them presumed. -/
theorem assemble_source (b:ℕ)(base odd mv:ℝ)
    (baseB:|base|≤2500*(9/10:ℝ)^b/b.factorial)
    (oddB:|odd|≤20*(9/10:ℝ)^b/b.factorial)
    (mvB:|mv|≤(16/100:ℝ)^2*((b:ℝ)^2*(106/100:ℝ)^b)/b.factorial):
    ‖((base+odd+mv:ℝ):ℂ)‖≤(Beta.Bhat b:ℝ)/b.factorial:=by
  rw[Complex.norm_real,Real.norm_eq_abs]
  have p:|base+odd+mv|≤|base|+|odd|+|mv|:= (abs_add_le ..).trans (add_le_add_right (abs_add_le ..) _)
  apply p.trans ((add_le_add (add_le_add baseB oddB) mvB).trans_eq ?_)
  unfold Beta.Bhat;push_cast;ring
end
end SphericalDesigns.Construction.Latitude.Kernel
