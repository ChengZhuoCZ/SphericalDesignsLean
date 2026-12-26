import SphericalDesigns.Dense.AxialSize
import SphericalDesigns.Dense.Swing
import SphericalDesigns.Dense.Range
import SphericalDesigns.Manuscript

/-! Soundness of the complete finite certificate. All measured modes,
including the positive degrees of order zero, vanish on the same cloud. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192

variable {A : Chart} {E O : Data} {ps : List Plan} {t : ℕ}

theorem Ready.axis_bound (z : Ready A E O ps) (e : A.L=t+1) (y : Rows t) :
    |∑ j : Node A, axis y (theta j)| ≤ 1/10000*‖y‖ := by
  have l := (layout z.geo).high
  have a := of_matches z.eSamples
  have b : 0+Width (0:Fin (t+1)) < E.L := by rw [a.lens,e];simp [Width]
  obtain ⟨x,r⟩ := (even_coeff y 0).expand b (by rw [a.parity])
  rw [a.parity] at r
  have h := expansion_size (by omega : t+1≤999) y (data_shape z.even).width.2 r
  apply (axial_residual z y r).trans
  linarith only [h,norm_nonneg y]

theorem Ready.initialBound (z : Ready A E O ps) (e : A.L=t+1) : InitialBound t A := by
  intro y
  rw [initial_eq]
  linarith only [(abs_le.mp (z.axis_bound e y)).2,total_swing (layout z.geo) e y]

theorem Ready.design (z : Ready A E O ps) (e : A.L=t+1) : HasSquareDesign t :=
  z.design_of_initial e (z.initialBound e)

theorem Completed.design (z : Completed (t+1)) : HasSquareDesign t := by
  obtain ⟨A,E,O,ps,e,w⟩ := z
  exact w.design e

theorem Span.design {a b : ℕ} (z : Span a b) (u : a≤t+1) (v : t+1<b) : HasSquareDesign t :=
  (z (t+1) u v).design

theorem Span.paper {a b : ℕ} (z : Span a b) (t : ℤ) (u : (a:ℤ)≤t+1) (v : t+1<(b:ℤ))
    (p : 1≤t) : PaperDesign t.toNat :=
  (hasSquareDesign_iff_paper _).mp (z.design (by omega) (by omega))

end
end SphericalDesigns.Dense

