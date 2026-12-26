import SphericalDesigns.Motion.Correction
import SphericalDesigns.LatitudeCosineExact

/-! Coupling a continuous latitude map to the nonlinear correction,
with exactly the same vertices and the same motion in both equations. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar Metric Set
open Latitude.PhysicalMass954 (latitudeAfter)
noncomputable section
set_option maxHeartbeats 2200000
variable {L n : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : space L n i}

def cosine (X Y : ℕ → ℝ) (w : space L n i) (k : ℤ) : ℝ :=
  ∑ a : Vertex L n i,
    Real.cos ((k:ℝ)*latitudeAfter L (angle X Y a) (w.val (a,true)) (w.val (a,false)))

def Zonal (X Y : ℕ → ℝ) (w : space L n i) : Prop :=
  ∀ k : ℤ, k.natAbs ≤ L-1 → cosine X Y w k =
    (L:ℝ)^2 * (∫ p : Sphere2, Real.cos ((k:ℝ)*Real.arccos (coordinate 2 p)) ∂normalizedArea)

theorem design (g : Grid L n i) (B : InCells i n X Y) (cap : ‖w‖ ≤ 85/1000)
    (zon : Zonal X Y w) (osc : value X Y w = 0) : HasSquareDesign (L-1) := by
  have lp : 0 < L := by exact_mod_cast g.positive
  unfold HasSquareDesign
  rw [Nat.sub_add_cancel lp]
  let v : Fin (L^2) → Sphere2 := fun j => moved X Y w (g.number j)
  refine ⟨v,(injective g B cap).comp g.number.injective,
    exact_of_lat_and_motion (by positivity) _ (zonal_of_cosines v ?_ (by positivity)) ?_⟩
  · intro k hk
    change (∑ j, Real.cos ((k:ℝ)*Real.arccos ((moved X Y w (g.number j)).val 2))) = _
    rw [Equiv.sum_comp g.number
      (fun a : Vertex L n i => Real.cos ((k:ℝ)*Real.arccos ((moved X Y w a).val 2))),Nat.cast_pow]
    simp_rw [latitude g.positive]
    exact zon k hk
  · apply (restrictOsc_zero _).mp
    rw [Equiv.sum_comp g.number (fun a : Vertex L n i => scaledRows (L-1) (moved X Y w a))]
    exact osc

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [FiniteDimensional ℝ P]

def domain (L n : ℕ) (i : Fin 26) (box : Set P) : Set (P × space L n i) :=
  box ×ˢ closedBall 0 (85/1000)

theorem product (cert : Arc.Matrices) (six : Dual.Six) (g : Grid L n i) (hi : i.val < 25)
    (big : 1000 ≤ L) (box : Set P) (bc : Convex ℝ box) (bk : IsCompact box)
    (bn : box.Nonempty) (U V : domain L n i box → ℕ → ℝ)
    (B : ∀ z, Arc.UniformCells i n (U z) (V z))
    (hx : Coordinates n U) (hy : Coordinates n V)
    (f : domain L n i box → P) (cf : Continuous f) (inside : ∀ z, f z ∈ box)
    (zonal : ∀ z, f z = z.val.1 → Zonal (U z) (V z) z.val.2) :
    HasSquareDesign (L-1) := by
  let D := domain L n i box
  let W : D → space L n i := fun z => z.val.2
  have cw : Continuous W := continuous_snd.comp continuous_subtype_val
  have cap (z : D) : ‖W z‖ ≤ 85/1000 := by
    simpa only [W,mem_closedBall,dist_zero_right] using z.property.2
  let A : D → space L n i := fun z => changeMotion (U z) (V z) (W z)
  have ca : Continuous A := cont cert g hi big B hx hy cw
  have valid (z : D) : (f z,A z) ∈ D := by
    refine ⟨inside z,?_⟩
    rw [mem_closedBall,dist_zero_right]
    exact (self cert six g hi big (B z) (cap z)).trans (by norm_num)
  let F : C(D,D) := ⟨fun z => ⟨(f z,A z),valid z⟩,(cf.prodMk ca).subtype_mk _⟩
  obtain ⟨z,fix⟩ := brouwer_fixed_point D (bc.prod (convex_closedBall ..))
    (bk.prod (isCompact_closedBall ..)) (bn.prod (nonempty_closedBall.mpr (by norm_num))) F
  have e : (f z,A z) = z.val := congrArg Subtype.val fix
  exact design g ((B z).inCells hi) (cap z) (zonal z (congrArg Prod.fst e))
    (residual_zero cert g hi big (B z) (congrArg Prod.snd e))

end
end SphericalDesigns.Construction.Motion

