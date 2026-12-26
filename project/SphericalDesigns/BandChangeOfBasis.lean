import SphericalDesigns.RadialBasis
import SphericalDesigns.Interval.BandInterpolation
open Polynomial Finset
open scoped Polynomial BigOperators
namespace SphericalDesigns.Polar
noncomputable section
def channelPoly (m k:ℕ)(c:Fin (k+1)→ℝ):ℝ[X]:=
  ∑i,(c i*gradNorm m i) • rawPoly m i
def channel (m k:ℕ)(c:Fin (k+1)→ℝ)(θ:ℝ):ℝ:=∑i,c i*radialCol m i θ
lemma channel_poly (m k:ℕ)(c:Fin (k+1)→ℝ)(θ:ℝ):
   channel m k c θ=(Real.sin θ)^m * (channelPoly m k c).eval (Real.cos θ):=by
  simp only [channel,channelPoly,Polynomial.eval_finset_sum,Polynomial.eval_smul,smul_eq_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl;intro i _
  unfold radialCol actualWave gradNorm rawWave rawPoly;ring

lemma channel_degree (m k:ℕ)(c:Fin (k+1)→ℝ):(channelPoly m k c).natDegree≤k:=by
  apply natDegree_sum_le_of_forall_le
  intro i _
  exact (natDegree_smul_le ..).trans ((natDegree_eq_of_degree_eq_some (rawPoly_degree m i)).le.trans (by omega))

lemma gradNorm_ne {m:ℕ}(hm:0<m)(i:ℕ):gradNorm m i≠0:=by
  unfold gradNorm eigInv;have a:=waveNorm_pos m i;positivity

/-- Exact, degree-controlled native→common basis expansion on the full sphere.
No interpolation at a finite spot grid is assumed. -/
theorem common_radial_basis (b j k:ℕ)(hb:0<b)(y:Fin (k+1)→ℝ):
   ∃v:Fin (2*j+k+1)→ℝ,∀θ,channel (b+2*j) k y θ=channel b (2*j+k) v θ:=by
  let p:=channelPoly (b+2*j) k y
  let q:=SphereCert.Support.radialLift j p
  have pd:= channel_degree (b+2*j) k y
  have d : q.natDegree≤2*j+k:=by
    have h:=SphereCert.Support.radialLift_degree (b+2*j+k) b j (by omega) p (by simpa [p] using pd)
    simpa only [q,show b+2*j+k-b = 2*j+k by omega] using h
  obtain ⟨c,eq⟩:=radial_basis_expansion b (2*j+k) q d
  use fun i=>c i/gradNorm b i
  intro θ
  rw[channel_poly,channel_poly]
  change (Real.sin θ)^(b+2*j)*p.eval _=_
  rw[SphereCert.Support.radialLift_eval]
  change _*q.eval _=_
  congr 2
  rw[eq]
  simp only[channelPoly,div_mul_cancel₀ _ (gradNorm_ne hb _)]

lemma channel_north (m k:ℕ)(y:Fin (k+1)→ℝ)(θ:ℝ):
   HasDerivAt (channel m k y) (∑i,y i*northCol m i θ) θ:=by
  exact HasDerivAt.fun_sum fun i _=>(radialDiff m i θ).hasDerivAt.const_mul _
lemma channel_east (m k:ℕ)(y:Fin (k+1)→ℝ)(θ:ℝ):
   (∑i,y i*eastCol m i θ)=(m:ℝ)*channel m k y θ/Real.sin θ:=by
  simp only[channel,eastCol,Finset.mul_sum,Finset.sum_div]
  apply sum_congr rfl;intro i _;ring

/-- Restriction preserves the actual meridional derivative and multiplies the
actual unit-east derivative by exactly the ratio of the azimuthal orders. -/
theorem common_tangents {b m k q:ℕ}(hb:0<b)(y:Fin (k+1)→ℝ)(v:Fin (q+1)→ℝ)
    (h:∀θ,channel m k y θ=channel b q v θ)(θ:ℝ):
    (∑i,y i*northCol m i θ)=(∑i,v i*northCol b i θ) ∧
    (∑i,y i*eastCol m i θ)=(m:ℝ)/b*(∑i,v i*eastCol b i θ):=by
  constructor
  · rw[←(channel_north m k y θ).deriv,←(channel_north b q v θ).deriv,funext h]
  · rw[channel_east,channel_east,h]
    have n:(b:ℝ)≠0:=by exact_mod_cast hb.ne'
    field_simp [n]
end
end SphericalDesigns.Polar
