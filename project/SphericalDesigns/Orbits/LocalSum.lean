import SphericalDesigns.Orbits.Node

namespace SphericalDesigns.Orbits
open Real Finset Polar
noncomputable section
set_option maxHeartbeats 850000

def term (b r k : ℕ) (x : Position) : ℝ :=
  x.z ^ k * (1-x.z^2)^(b*r) * cheb x.v r

def keep (sym : Bool) (k : ℕ) : Prop := sym = false ∨ k % 2 = 0

instance (sym : Bool) (k : ℕ) : Decidable (keep sym k) := by
  unfold keep; infer_instance

variable {b : ℕ} {sym : Bool} {d : Kind} {x : Position}

lemma side_sum (h : Valid sym d x) (k : ℕ) :
    ∑ u : Fin (copies (d.twice sym)), (side u x.z)^k =
      if keep sym k then (copies (d.twice sym):ℝ)*x.z^k else 0 := by
  cases sym with
  | false =>
    change (∑ u : Fin 1, (side u x.z)^k) = if keep false k then (↑(1:ℕ):ℝ)*x.z^k else 0
    simp [side,keep]
  | true =>
    cases e : d.equator
    · rw [show d.twice true = true by simp [Kind.twice,e]]
      change (∑ u : Fin 2, (side u x.z)^k) = if keep true k then (↑(2:ℕ):ℝ)*x.z^k else 0
      rw [Fin.sum_univ_two]
      change x.z^k + (-x.z)^k = _
      rcases Nat.even_or_odd k with he|ho
      · rw [he.neg_pow,if_pos (show keep true k from Or.inr (Nat.even_iff.mp he)),Nat.cast_ofNat,two_mul]
      · have ne : ¬keep true k := by
          unfold keep
          have := Nat.odd_iff.mp ho
          simp [this]
        rw [ho.neg_pow,if_neg ne,add_neg_cancel]
    · rw [show d.twice true = false by simp [Kind.twice,e]]
      change (∑ u : Fin 1, (side u x.z)^k) = if keep true k then (↑(1:ℕ):ℝ)*x.z^k else 0
      by_cases hz : k = 0
      · simp [hz,keep]
      · simp [side,h.pin e,zero_pow hz]

lemma draw_ring (h : Valid sym d x) (bp : 0 < b) (r k : ℕ)
    (u : Fin (copies (d.twice sym))) (a : Fin (copies d.free)) :
    ∑ j : Fin (2*b), wave (2*b*r) k (draw b sym d x (u,a,j)) =
      ((2*b:ℕ):ℂ) * (side u x.z:ℂ)^k * (((1-x.z^2)^(b*r):ℝ):ℂ) *
        (turn (side a (arccos x.v)))^r := by
  change (∑ j : Fin (2*b), wave (2*b*r) k (onRing (2*b) (base b (side u x.z) x.v a) j)) = _
  have coord_eq : coord 2 (base b (side u x.z) x.v a) = (side u x.z:ℂ) :=
    point_z b a 0 x.v (h.side_bound u)
  rw [ring_wave _ _ _ (by omega),if_pos (dvd_mul_right (2*b) r),wave,pow_mul,coord_eq,
    base_power bp _ _ (h.side_bound u),side_sq,mul_pow,← Complex.ofReal_pow,← pow_mul]
  ring

lemma draw_alias (h : Valid sym d x) (bp : 0 < b) (r k : ℕ) :
    ∑ j : Local b sym d, wave (2*b*r) k (draw b sym d x j) =
      if keep sym k then (d.size b sym:ℂ)*(term b r k x:ℂ) else 0 := by
  rw [Fintype.sum_prod_type]
  simp only [Fintype.sum_prod_type,draw_ring h bp,← mul_sum,turns h.arc]
  simp only [← sum_mul,← mul_sum,← Complex.ofReal_pow,← Complex.ofReal_sum,side_sum h]
  split <;> simp [term,Kind.size] <;> ring

lemma draw_other (bp : 0 < b) (m k : ℕ) (e : ¬2*b ∣ m) :
    ∑ j : Local b sym d, wave m k (draw b sym d x j) = 0 := by
  rw [Fintype.sum_prod_type]
  apply sum_eq_zero
  intro u _
  rw [Fintype.sum_prod_type]
  apply sum_eq_zero
  intro a _
  change (∑ j : Fin (2*b), wave m k (onRing (2*b) (base b (side u x.z) x.v a) j)) = _
  rw [ring_wave _ _ _ (by omega),if_neg e]

lemma pole_wave (m k : ℕ) : wave m k pole = if m = 0 then 1 else 0 := by
  have z : coord 2 pole = 1 := by
    change ((cos (0:ℝ):ℝ):ℂ) = _
    simp
  rw [wave,z,pole,plus_latlon]
  simp [zero_pow_eq]

end
end SphericalDesigns.Orbits
