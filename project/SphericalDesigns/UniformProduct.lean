import SphericalDesigns.FiniteBrouwer
import SphericalDesigns.ChartCorrection
open Set Metric
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

/-- The non-zonal codomain actually used in the uniform proof. J₁ is not
claimed onto the larger vector space that also contains the absent zonal rows. -/
abbrev OscIdx (t:ℕ):=Σ j:Fin t,Fin (j.val+1) × Bool
abbrev OscRows (t:ℕ):=EuclideanSpace ℝ (OscIdx t)
def restrictOsc (t:ℕ) (v:FullRows t):OscRows t:=
  WithLp.toLp 2 fun i=>v ⟨i.1,.inr i.2⟩

lemma restrictOsc_zero {t:ℕ} (v:FullRows t):
    restrictOsc t v=0 ↔ projectOsc t v=0:=by
  constructor
  · intro h;ext i;rcases i with ⟨d,u|q⟩
    · rfl
    · exact congrArg (fun x:OscRows t=>x ⟨d,q⟩) h
  · intro h;ext i;rcases i with ⟨d,q⟩
    exact congrArg (fun x:FullRows t=>x ⟨d,.inr q⟩) h

/-- Product-bound integration in the last step of pp.38–39. The actual
self-map estimate comes from the true clustered zero-order error and the
exact geodesic Taylor bound; no full-rank assumption on zonal rows. -/
lemma uniform_nonlinear_radius {E F:Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (R:F→L[ℝ]E) (f0 d:F)
    (op:‖R‖ ≤ 1/Real.sqrt 0.0017)
    (h0:‖R f0‖≤0.034+0.0001/Real.sqrt 0.0017)
    (hr:‖d‖≤(Real.sqrt 3/8)*0.085^2): ‖R (f0+d)‖≤0.085:=by
  have p:0<Real.sqrt (0.0017:ℝ):=by positivity
  calc
    _≤‖R f0‖+‖R d‖:=by rw[map_add];exact norm_add_le _ _
    _≤(0.034+0.0001/Real.sqrt 0.0017)+(1/Real.sqrt 0.0017)*((Real.sqrt 3/8)*0.085^2):=
        add_le_add h0 ((R.le_opNorm d).trans (mul_le_mul op hr (norm_nonneg _) (by positivity)))
    _≤_:=by convert uniform_motion_margin.le.trans (show (0.07437:ℝ)≤0.085 by norm_num) using 1 <;> ring

/-- Conditional last-mile theorem. Hypotheses are exactly the self-mapping,
radius and two simple geometric bounds on the input box, NOT existence of a
design or simultaneous roots. -/
theorem uniform_design_product (t:ℕ){P E:Type*}
    [NormedAddCommGroup P][NormedSpace ℝ P][FiniteDimensional ℝ P]
    [NormedAddCommGroup E][NormedSpace ℝ E][FiniteDimensional ℝ E]
    (box:Set P)(bc:Convex ℝ box)(bk:IsCompact box)(bn:box.Nonempty)
    (lat:P×E→P)(nodes:P×E→Fin ((t+1)^2)→Sphere2)
    (J:P→E→ₗ[ℝ]OscRows t)(R:P→OscRows t→ₗ[ℝ]E)
    (ri:∀p∈box,∀v,J p (R p v)=v)
    (la:∀z∈box ×ˢ closedBall (0:E) 0.085,lat z∈box)
    (mv:∀z∈box ×ˢ closedBall (0:E) 0.085,
      ‖R z.1 (restrictOsc t (∑i,scaledRows t (nodes z i))-J z.1 z.2)‖≤0.085)
    (ct:ContinuousOn (fun z:P×E=>(lat z,-R z.1 (restrictOsc t (∑i,scaledRows t (nodes z i))-J z.1 z.2))) (box ×ˢ closedBall (0:E) 0.085))
    (zonal:∀p∈box,∀u∈closedBall (0:E) 0.085,lat (p,u)=p→
      ∀k,0<k→k≤t→harmonicResidual (nodes (p,u)) 0 k=0)
    (sep:∀p∈box,∀i j,i≠j→2*(0.085/((t:ℝ)+1)) < dist (nodes (p,0) i) (nodes (p,0) j))
    (travel:∀p∈box,∀u∈closedBall (0:E) 0.085,∀i,dist (nodes (p,0) i) (nodes (p,u) i)≤0.085/((t:ℝ)+1)):
    HasSquareDesign t:=by
  have m : ∀z∈box ×ˢ closedBall (0:E) 0.085,
    -R z.1 (restrictOsc t (∑i,scaledRows t (nodes z i))-J z.1 z.2)∈closedBall (0:E) 0.085 :=by
    intro z hz;rw[Metric.mem_closedBall,dist_zero_right,norm_neg];exact mv z hz
  obtain ⟨p,pb,u,ub,fix,zero⟩:=simultaneous_zero box (closedBall (0:E) 0.085) bc
    (convex_closedBall ..) bk (isCompact_closedBall ..) bn (nonempty_closedBall.mpr (by norm_num))
    lat (fun z=>restrictOsc t (∑i,scaledRows t (nodes z i))) J R ri la m ct
  exact ⟨nodes (p,u),injective_of_separated_motion _ _ _ (sep p pb) (travel p pb u ub),
    exact_of_lat_and_motion (by positivity) _ (zonal p pb u ub fix) ((restrictOsc_zero _).mp zero)⟩
end
end SphericalDesigns.Polar
