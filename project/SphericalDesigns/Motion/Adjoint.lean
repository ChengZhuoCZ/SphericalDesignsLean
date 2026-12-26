import SphericalDesigns.Motion.Linear

/-! Identification of the derivative on the constrained motion space
with the same Fourier samples used for the low- and high-order bounds. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (south east oscDrop actual_pair_modes true_north_read
  true_east_read polygonAngle northAverage complexTest)
open scoped RealInnerProductSpace InnerProduct ComplexConjugate
noncomputable section
set_option maxHeartbeats 2000000
variable {L n N t : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

lemma read_sample (L : ℕ) (y : OscRows t) (θ s : ℝ) (k : Fin N)
    (nz : sin θ ≠ 0) (b : Bool) :
    read L y θ (polygonAngle N s k) b = Orders.sample L y θ 1 s b k := by
  rw [read,actual_pair_modes,Orders.sample,ringEval,Fintype.sum_sigma,Complex.re_sum]
  apply sum_congr rfl
  intro d _
  rw [Complex.re_sum]
  apply sum_congr rfl
  intro m _
  apply congrArg Complex.re
  cases b
  · simp only [Orders.realColumn,direction,Bool.false_eq_true,if_false,map_smul,Complex.real_smul,
      true_east_read _ _ _ _ _ nz,Orders.test,complexTest]
    push_cast
    ring
  · simp only [Orders.realColumn,direction,if_true,map_smul,Complex.real_smul,
      true_north_read,Orders.test,complexTest]
    push_cast
    ring

lemma angle_ne (g : Grid L n i) (B : InCells i n X Y) (j : Fin n) (b : Bool) :
    sin (ordinate L n i X Y b j.val/L) ≠ 0 := by
  intro h
  have e := g.angle_margin B j.isLt b
  rw [h,mul_zero] at e
  exact (Nat.cast_nonneg _).not_gt e

theorem samples_eq (g : Grid L n i) (B : InCells i n X Y) (y : OscRows (L-1)) :
    ‖((J L n i X Y)†) y‖^2 = Counts.samples L n i X Y y := by
  rw [adjoint,center_norm,Fintype.sum_sigma,Counts.samples,Orders.form,←Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro j _
  rw [Fintype.sum_sum_type]
  have a (k : Fin (q L n i j)) (b : Bool) :
      (probe X Y y : Field L n i) (⟨j,.inl k⟩,b) =
      Orders.sample L y (ordinate L n i X Y true j.val/L) 1 (phaseA n j) b k :=
    read_sample L y _ _ _ (angle_ne g B j true) b
  have c (k : Fin (p L n i j)) (b : Bool) :
      (probe X Y y : Field L n i) (⟨j,.inr k⟩,b) =
      Orders.sample L y (ordinate L n i X Y false j.val/L) 1 (phaseB n j) b k :=
    read_sample L y _ _ _ (angle_ne g B j false) b
  simp only [mean,northAverage,a,c,Orders.realRing]

theorem lower (cert : Arc.Matrices) (g : Grid L n i) (hi : i.val < 25)
    (big : 1000 ≤ L) (B : Arc.UniformCells i n X Y) (y : OscRows (L-1)) :
    √(17/10000)*‖y‖ ≤ ‖((J L n i X Y)†) y‖ := by
  apply (sq_le_sq₀ (by positivity) (norm_nonneg _)).mp
  rw [mul_pow,sq_sqrt (by norm_num),samples_eq g (B.inCells hi)]
  exact Arc.uniform_frame cert g hi big B y

end
end SphericalDesigns.Construction.Motion

