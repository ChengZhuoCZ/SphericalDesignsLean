import SphericalDesigns.Dense.PolygonSum

/-! All nonzero longitude orders of the initial sum. The first multiples
enter with their signs, which are opposite on the two shifted polygons. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192
open Construction
open Construction.Latitude.PhysicalMass954.BoxCert (sparseSource ringSourceAll polygonAngle anchorAngle)
variable {t q L : ℕ} {a : Beam} {g : Spot} {A : Chart}

lemma swing_second (p : Placed (t+1) g) (l : t+1≤999) (y : Rows t) :
    (∑ i : Fin g.p, swing y g.b.angle (polygonAngle g.p (1/2) i)) ≤
      (∑ m, prominent g.q g.b (1/2) y m)+16/10^8*‖y‖ := by
  by_cases h : g.q=13
  · have z (m : Fin (t+1)) : prominent g.q g.b (1/2) y m = 0 := by
      simp [prominent,Beam.raw,Beam.constAt,Spot.b,h,dark]
    rw [show g.p=0 from if_pos h]
    simp only [Finset.univ_eq_empty,sum_empty,z,sum_const_zero,zero_add]
    positivity
  · have b : Foot (t+1) g.q g.b := by rw [Spot.b,if_neg h];exact p.snd h
    rw [show g.p=g.q from if_neg h]
    exact swing_ring b l p.qp _ y

lemma lead_pair (p : Placed L g) (y : Rows t) :
    fee g y = 2*((∑ m, prominent g.q g.a 0 y m)+(∑ m, prominent g.q g.b (1/2) y m)) := by
  have r : 0 < g.q := lt_of_lt_of_le (by decide) p.qp
  have h := Aliases.shifted r 0
  rw [zero_add,Aliases.at_zero r] at h
  rw [fee,←sum_add_distrib,mul_sum]
  apply sum_congr rfl;intro m _
  simp only [prominent,Spot.primary,Aliases.at_zero r,h,Complex.neg_re,Complex.one_re]
  split <;> ring

lemma swing_spot (p : Placed (t+1) g) (l : t+1≤999) (y : Rows t) :
    pairTotal g (swing y)+pairTotal g (swing y) ≤ 64/10^8*‖y‖+fee g y := by
  rw [lead_pair p,pairTotal]
  linarith only [swing_ring p.fst l p.qp 0 y,swing_second p l y]

lemma swing_equator (l : 2*(t+1) ≤ q) (y : Rows t) :
    (∑ i : Fin q, swing y (π/2) (polygonAngle q 0 i)) = 0 := by
  unfold swing;rw [sum_comm]
  apply sum_eq_zero;intro m _
  rw [ring_eq]
  by_cases h : m.val=0
  · simp [h]
  · have u : ¬ q ∣ m.val := fun w => by have := Nat.le_of_dvd (by omega) w;omega
    simp [sparseSource,u]

theorem total_swing (w : Layout A) (e : A.L=t+1) (y : Rows t) :
    (∑ i : Node A, swing y (theta i) (phi i)) ≤ 2/10000*‖y‖ + surcharge A y := by
  rw [seed_sum A (swing y) (swing_flip y),swing_equator (by rw [←e];exact w.mid),add_zero]
  apply le_trans (sum_le_sum fun j _ => swing_spot (by rw [←e];exact w.place j)
    (by rw [←e];exact w.high) y)
  rw [sum_add_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,←mul_assoc]
  have v : (A.spots.length:ℝ) ≤ 271 := by exact_mod_cast w.num
  exact add_le_add (mul_le_mul_of_nonneg_right (by linarith only [v]) (norm_nonneg _)) le_rfl

theorem initial_eq (A : Chart) (y : Rows t) :
    ⟪y,initial t A⟫ = (∑ i : Node A, axis y (theta i)) + ∑ i : Node A, swing y (theta i) (phi i) := by
  rw [initial,inner_sum,←sum_add_distrib]
  exact sum_congr rfl fun i _ => split_test y (theta i) (phi i)

end
end SphericalDesigns.Dense

