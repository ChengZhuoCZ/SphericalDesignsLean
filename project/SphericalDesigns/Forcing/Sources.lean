import SphericalDesigns.Forcing.Power

namespace SphericalDesigns.Construction.Forcing
open Real SphereCert.Support BoxFFT Counts Arc Bridge Projector
open SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536

variable {L n k : ℕ} {i : Fin 26} {X Y : ℕ → ℝ} {w : Motion.space L n i} {s : Bool}

lemma charge_eq (d k : ℕ) :
    (charge (min 128 d) k:ℝ) =
      Motion.weight d (k-1)*(85/1000)^2 +
        (if d=40 ∧ 3 ≤ k then ((k:ℝ)+2)*(62/100)^k/k.factorial else 0) := by
  rw [charge,clipped_rate,Rat.cast_add,Rat.cast_mul,rate_eq,skew]
  simp only [show min 128 d = 40 ↔ d=40 by omega]
  split <;> push_cast <;> rfl

lemma individual (g : Grid L n i) (hi : i.val < 25) (u : UniformCells i n X Y)
    (hw : ‖w‖ ≤ 85/1000) (j : Fin n) (lo : 1 ≤ k) :
    |Motion.variation X Y w j k| ≤ Motion.weight (levelN n j) (k-1)*(85/1000)^2 := by
  obtain ⟨p,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
  exact (Motion.variation_bound g (u.inCells hi) hw j p).trans
    (mul_le_mul_of_nonneg_left (Motion.group_limit hw j) (rate_nonneg ..))

theorem encloses (g : Grid L n i) (hi : i.val < 25) (u : UniformCells i n X Y)
    (hw : ‖w‖ ≤ 85/1000) (j : Fin n)
    (b : (sourceBox i (levelN n j)).represented (localX s (X j)) (Y j))
    (l : 1 ≤ k) (h : k ≤ 15) :
    (zone i (min 128 (levelN n j)) k).Holds B (sign s k * source X Y w j k) := by
  have p := individual g hi u hw j l
  by_cases a : k < 3
  · refine zone_ok (x:=0) (by simp [nominal,a,Deficit.zero,ZBox.Holds]) ?_
    rw [source,low_zero g (u.inCells hi) j.isLt a,zero_add,sub_zero,abs_mul,sign_abs,one_mul,
      charge_eq,if_neg (by omega),add_zero]
    exact p
  have ex := extra_small g (u.inCells hi) j.isLt (by omega : k ≤ 100)
  refine zone_ok (poly_cell g hi u j.isLt b (by omega) h) ?_
  rw [source,base,←mul_sub,abs_mul,sign_abs,one_mul,charge_eq]
  simp only [
    (by omega : 3 ≤ k),and_true]
  rw [add_assoc,add_sub_cancel_left,add_comm (extra ..)]
  exact (abs_add_le ..).trans (add_le_add p ex)

theorem from_profile {W : Projector.Limits} (v : Profile i W)
    (g : Grid L n i) (hi : i.val < 25) (u : UniformCells i n X Y)
    (hw : ‖w‖ ≤ 85/1000) (j : Fin n)
    (b : (sourceBox i (levelN n j)).represented (localX s (X j)) (Y j))
    (l : 1 ≤ k) (h : k ≤ 15) :
    let d := min 128 (levelN n j)
    |10^9*(sign s k * source X Y w j k) - readNum (W.source k).mid d| ≤
      (readNum (W.source k).rad d:ℝ) := by
  obtain ⟨p,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
  exact contained.width (v.2.1 ⟨p,by omega⟩ ⟨_,by omega⟩) (encloses g hi u hw j b l h)

theorem near_power {W : Projector.Limits} (v : Profile i W)
    (g : Grid L n i) (hi : i.val < 25) (hn : 528 ≤ n) (u : UniformCells i n X Y)
    (hw : ‖w‖ ≤ 85/1000) {d : ℕ} (hd : d < 256) (s : Bool)
    (l : 1 ≤ k) (h : k ≤ 15) :
    |10^9*(sign s k * source X Y w ⟨site n s d,site_lt (by omega) s⟩ k) - readNum (W.source k).mid d| ≤
      (readNum (W.source k).rad d:ℝ) := by
  have b := u.local_box hi hn (show d < 304 by omega) s
  rw [←source_eq i hn (by omega : d < 304) s] at b
  have t := from_profile v g hi u hw ⟨site n s d,site_lt (by omega) s⟩ b l h
  dsimp only at t
  rw [site_level (by omega),levelN,min_eq_left (show d ≤ n-1-d by omega)] at t
  by_cases e : d < 128
  · rwa [min_eq_right e.le] at t
  rw [min_eq_left (by omega)] at t
  obtain ⟨p,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
  have a := v.2.2 ⟨p,by omega⟩ ⟨d-128,by omega⟩
  dsimp only at a
  rw [show 128+(d-128)=d by omega] at a
  rw [a.1,a.2];exact t

end
end SphericalDesigns.Construction.Forcing
