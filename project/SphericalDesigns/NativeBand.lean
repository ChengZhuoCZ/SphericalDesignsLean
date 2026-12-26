import SphericalDesigns.BandNorm
import SphericalDesigns.Interval.BlockClass313
open scoped BigOperators
namespace SphericalDesigns
noncomputable section
namespace NativeBand
open Finset Polar SphereCert.Support.Seed313.Endpoint.LastBlock

/-- Homogeneity raises a strict unit-sphere bound for a signed rectangular
Gram form to an arbitrary vector of positive norm, without constraining the
signs of the row weights. -/
theorem signed_homogeneous {d p:ℕ} (a:Fin p→Fin d→ℝ)(w:Fin p→ℝ)(δ:ℝ)
    (h:∀x:Fin d→ℝ,(∑i,(x i)^2)=1→δ<∑r,w r*(∑i,a r i*x i)^2)
    (v:Fin d→ℝ)(hv:0<∑i,(v i)^2):
    δ*(∑i,(v i)^2)<∑r,w r*(∑i,a r i*v i)^2:=by
  let n:=Real.sqrt (∑i,(v i)^2)
  have np:0<n:=Real.sqrt_pos.mpr hv
  have n2:n^2=∑i,(v i)^2:=Real.sq_sqrt hv.le
  have vv:(∑i,(v i/n)^2)=1:=by
    simp only [div_pow,←sum_div,n2,div_self hv.ne']
  have z:=h (fun i=>v i/n) vv
  have row (r:Fin p) : w r*(∑i,a r i*(v i/n))^2=
      (w r*(∑i,a r i*v i)^2)/n^2:=by
    simp only [←mul_div_assoc,←sum_div,div_pow]
  simp only [row,←sum_div] at z
  simpa only [n2] using (lt_div_iff₀ (sq_pos_of_pos np)).mp z

lemma combo_sum {n:ℕ} (s:Combo)(a b y:Fin n→ℝ):
   (∑i,y i*comboReal s (a i) (b i))=comboReal s (∑i,y i*a i) (∑i,y i*b i):=by
  cases s <;> simp [comboReal,mul_add,mul_sub,sum_add_distrib,sum_sub_distrib]

lemma combo_scale (s:Combo)(x a b:ℝ):comboReal s (x*a) (x*b)=x*comboReal s a b:=by
  cases s <;> simp [comboReal,mul_add,mul_sub]

def axisColumn (east:Bool)(m i:ℕ)(θ:ℝ):ℝ:=if east then eastCol m i θ else northCol m i θ

/-- A common coefficient expansion valid *at all latitudes* simultaneously
represents any of the paper's four row types for either real tangent. -/
theorem combo_tangents {b m k d:ℕ}(hb:0<b)(y:Fin (k+1)→ℝ)(v:Fin (d+1)→ℝ)
    (h:∀θ,channel m k y θ=channel b d v θ)(s:Combo)(e:Bool)(θ φ:ℝ):
    (∑i,y i*comboReal s (axisColumn e m i θ) (axisColumn e m i φ))=
    (if e then (m:ℝ)/b else 1)*(∑i,v i*comboReal s (axisColumn e b i θ) (axisColumn e b i φ)):=by
  rw[combo_sum,combo_sum]
  cases e
  · simp only [axisColumn,Bool.false_eq_true,ite_false,one_mul,(common_tangents hb y v h θ).1,(common_tangents hb y v h φ).1]
  · simp only [axisColumn,ite_true,(common_tangents hb y v h θ).2,(common_tangents hb y v h φ).2,combo_scale]

/-- Same restriction and correct continuous norm bound, already with the
precise common degree 20 of the t=313 band. -/
theorem native_representation (j k:ℕ)(len:2*j+k=20)(y:Fin (k+1)→ℝ):
    ∃v:Fin 21→ℝ,(∀θ,channel (293+2*j) k y θ=channel 293 20 v θ) ∧
    (∑i,(y i)^2)≤(((293+2*j:ℕ):ℝ)/293)^2*(∑i,(v i)^2):=by
  have vv:∃v:Fin (20+1)→ℝ,∀θ,channel (293+2*j) k y θ=channel 293 20 v θ:=by
    rw[←len];exact common_radial_basis 293 j k (by decide) y
  obtain ⟨v,h⟩:=vv
  refine ⟨v,h,?_⟩
  have a:=native_coeff_norm (b:=292) (m:=292+2*j) (by omega) y v
  have mm:292+2*j+1=293+2*j:=by omega
  rw[mm] at a
  have q:=a h
  convert q using 1 <;> push_cast <;> ring
end NativeBand
end
end SphericalDesigns
