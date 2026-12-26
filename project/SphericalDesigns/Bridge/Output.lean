import SphericalDesigns.Bridge.System

/-! Assembly of the joint Brouwer map. Its physical linear action has
no error. All estimates for invariance concern only the amplitude of
the actual field on the specified input box. -/
namespace SphericalDesigns.Construction.Bridge
open Real Counts SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1600000
variable {L n : ℕ} {i : Fin 26} {k : ℤ}

def rhs (v : Field n) (w : Motion.space L n i) : Whole n :=
  both L n + correction L n i + nonlinear (X v) (Y v) w

def targets (L n : ℕ) (i : Fin 26) (v : Field n) : Bool → ℝ :=
  ends n (trial L n i (X v) (Y v))

def output (L : ℕ) (b : Whole n) (z : Aux n) : Field n :=
  unrounded L n + inside n (b + supplement L n z)

def selected (reg : Regular L n) (v : Field n) (w : Motion.space L n i) : Aux n :=
  solve reg (outside n (rhs v w), targets L n i v - ends n (inside n (rhs v w)))

lemma selected_balanced (reg : Regular L n) (v : Field n) (w : Motion.space L n i) :
    Balanced L n (rhs v w) (targets L n i v) (selected reg v w) := balanced reg _ _

theorem fixed_zonal (g : Counts.Grid L n i) (hi : i.val < 25) {v : Field n}
    {w : Motion.space L n i} (B : v ∈ box n i) (hw : ‖w‖ ≤ 85/1000)
    {z : Aux n} (h : Balanced L n (rhs v w) (targets L n i v) z)
    (fix : report n (output L (rhs v w) z) = v) : Motion.Zonal (X v) (Y v) w := by
  have e := trial_fixed g fix (by
    intro j p
    have u := ends_pole h.2 j p
    change 0 + inside n _ false j = _
    rw [zero_add]
    exact u)
  intro k hk
  rw [SphericalDesigns.Polar.angular_target]
  have p := correct_unrounded g hk
  have q := congrArg (observe L n (k/L)) e
  rw [output,map_add,observe_balanced g hk h,rhs,map_add,map_add,full_correction g hk,
    full_nonlinear g hk ((extract_box B).inCells hi) hw] at q
  unfold desired at p
  linarith only [p,q]

abbrev Domain (L n : ℕ) (i : Fin 26) := Motion.domain L n i (box n i)
def update (reg : Regular L n) (x : Domain L n i) : Field n :=
  report n (output L (rhs x.val.1 x.val.2) (selected reg x.val.1 x.val.2))

lemma cap (x : Domain L n i) : ‖x.val.2‖ ≤ 85/1000 := by
  simpa only [Metric.mem_closedBall,dist_zero_right] using x.property.2

lemma cont_X (L : ℕ) (i : Fin 26) :
    Motion.Coordinates n (fun x : Domain L n i => X x.val.1) :=
  fun j => (coord_X j).comp (continuous_fst.comp continuous_subtype_val)
lemma cont_Y (L : ℕ) (i : Fin 26) :
    Motion.Coordinates n (fun x : Domain L n i => Y x.val.1) :=
  fun j => (coord_Y j).comp (continuous_fst.comp continuous_subtype_val)

theorem update_cont (g : Counts.Grid L n i) (hi : i.val < 25) (reg : Regular L n) :
    Continuous (update reg (i:=i)) := by
  have r : Continuous fun x : Domain L n i => rhs x.val.1 x.val.2 :=
    continuous_const.add (continuous_nonlinear g (cont_X L i) (cont_Y L i)
      (continuous_snd.comp continuous_subtype_val)
      (fun x => (extract_box x.property.1).inCells hi) cap)
  have t : Continuous fun x : Domain L n i => targets L n i x.val.1 :=
    (ends n).toContinuousLinearMap.continuous.comp
      ((trial_cont L i).comp (continuous_fst.comp continuous_subtype_val))
  have s : Continuous fun x : Domain L n i => selected reg x.val.1 x.val.2 :=
    (solve reg).toContinuousLinearMap.continuous.comp
      (((outside n).toContinuousLinearMap.continuous.comp r).prodMk (t.sub
        ((ends n).toContinuousLinearMap.continuous.comp ((inside n).toContinuousLinearMap.continuous.comp r))))
  exact (report n).toContinuousLinearMap.continuous.comp (continuous_const.add
    ((inside n).toContinuousLinearMap.continuous.comp (r.add
      ((supplement L n).toContinuousLinearMap.continuous.comp s))))

def Invariant (L n : ℕ) (i : Fin 26) : Prop :=
  ∀ (v : Field n) (w : Motion.space L n i), v ∈ box n i → ‖w‖ ≤ 85/1000 →
    ∀ z, Balanced L n (rhs v w) (targets L n i v) z → report n (output L (rhs v w) z) ∈ box n i

theorem design (cert : Arc.Matrices) (six : Dual.Six) (g : Counts.Grid L n i) (hi : i.val < 25)
    (big : 1000 ≤ L) (reg : Regular L n) (inv : Invariant L n i) : HasSquareDesign (L-1) := by
  refine Motion.product cert six g hi big (box n i) (box_convex ..) (box_compact ..)
    (box_nonempty hi _) (fun x => X x.val.1) (fun x => Y x.val.1)
    (fun x => extract_box x.property.1) (cont_X L i) (cont_Y L i) (update reg)
    (update_cont g hi reg) ?_ ?_
  · exact fun x => inv _ _ x.property.1 (cap x) _ (selected_balanced reg _ _)
  · exact fun x => fixed_zonal g hi x.property.1 (cap x) (selected_balanced reg _ _)

end
end SphericalDesigns.Construction.Bridge
