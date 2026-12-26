import SphericalDesigns.Counts.Margins

/-! Both possible mechanisms of separation within one group. -/
namespace SphericalDesigns.Construction.Counts
open Real Finset SphericalDesigns.Mask.Tail SphericalDesigns.Wind SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (polygonAngle)
noncomputable section
set_option maxHeartbeats 950000

variable {L n j k : ℕ} {i : Fin 26} {X Y : ℕ → ℝ}

lemma scaled_gap {a b φ ψ : ℝ} (lp : 0 < (L:ℝ)) (h : 4/5 < |a-b|)
    (a0 : a/L ∈ Set.Icc 0 π) (b0 : b/L ∈ Set.Icc 0 π) :
    1/(2*(L:ℝ)) < dist (latlon (a/L) φ) (latlon (b/L) ψ) := by
  apply lt_of_lt_of_le _ (latitude_chord_lower a0 b0)
  rw [← sub_div,abs_div,abs_of_pos lp]
  have r : 1/2 < 2/π*|a-b| := by
    rw [div_mul_eq_mul_div, lt_div_iff₀ pi_pos]
    linarith only [h,pi_lt_d6]
  rw [← mul_div_assoc,show 1/(2*(L:ℝ)) = 1/2/L by ring]
  exact (div_lt_div_iff_of_pos_right lp).mpr r

lemma Grid.across (g : Grid L n i) (B : InCells i n X Y)
    (jk : j < k) (kn : k < n) (r u : Bool) :
    4/5 < |ordinate L n i X Y r j - ordinate L n i X Y u k| := by
  let c := centerAt L (2*n+1)
  let f := ordinate L n i X Y
  have disp (a : Bool) (v : ℕ) (vn : v < n) : |f a v - c v| ≤ 9/10 := by
    cases a
    · exact ((g.sites B).gaps v vn).2
    · exact ((g.sites B).gaps v vn).1
  have lower := (abs_le.mp (disp u k kn)).1
  have upper := (abs_le.mp (disp r j (jk.trans kn))).2
  have du : (j:ℝ)+1 ≤ k := by exact_mod_cast jk
  have sep : 5929/1000 ≤ c k - c j := by
    unfold c centerAt
    linarith only [g.spacing.1,mul_le_mul_of_nonneg_right du g.mesh_product.1.le]
  change _ < |f r j - f u k|
  exact lt_of_lt_of_le (by linarith only [lower,upper,sep]) (neg_le_abs _)

lemma Grid.different_sizes (g : Grid L n i) (B : InCells i n X Y) (jn : j < n)
    (pos : 0 < p L n i j) (ne : q L n i j ≠ p L n i j) :
    4/5 < |ordinate L n i X Y true j - ordinate L n i X Y false j| := by
  have nz : levelN n j ≠ 0 := fun h => (Nat.ne_of_gt pos) ((g.sizes jn).1 h).2
  have e : uneven (levelN n j) (mass L n i j) := by
    unfold p q at ne
    rw [if_neg nz] at ne
    exact ⟨nz,by omega⟩
  let m := mass L n i j
  let s := halfSpace (levelN n j) m (X j) (Y j)
  have d := (g.uneven_location jn e).2
  obtain ⟨lo,b,_⟩ := g.at40 B jn d
  change 2/5 < s at b
  have h : 1 ≤ factor m := factor_lower (by change 680 < (m:ℝ) at lo; linarith)
  have fp : 0 < factor m := by linarith
  have sm : 2*s ≤ s / factor m + factor m*s := by
    rw [← sub_le_iff_le_add,le_div_iff₀ fp]
    linarith only [mul_nonneg (sq_nonneg (factor m-1)) (show 0 ≤ s by linarith only [b])]
  simp only [ordinate,plusOffset,minusOffset,if_true,if_false,Bool.false_eq_true,if_pos e]
  apply lt_of_lt_of_le _ (neg_le_abs _)
  unfold s m at sm b
  linarith only [sm,b]

lemma polygon_separate {N : ℕ} {θ η : ℝ} (lp : 0 < (L:ℝ))
    (x y : Fin N) (s : ℝ) (a b : ℕ) (ha : a ≤ 1) (hb : b ≤ 1)
    (ne : 2*x.val+a ≠ 2*y.val+b) (hx : (N:ℝ) < 4*L*sin θ) (hy : (N:ℝ) < 4*L*sin η) :
    1/(2*(L:ℝ)) < dist (latlon θ (polygonAngle N (s+a/2) x))
      (latlon η (polygonAngle N (s+b/2) y)) := by
  let ax : Fin (2*N) := ⟨2*x.val+a,by omega⟩
  let by' : Fin (2*N) := ⟨2*y.val+b,by omega⟩
  have diff : ax ≠ by' := fun h => ne (congrArg Fin.val h)
  have ex : polygonAngle N (s+a/2) x = 2*π*s/N + π*ax.val/N := by
    dsimp [polygonAngle,ax]
    push_cast
    ring
  have ey : polygonAngle N (s+b/2) y = 2*π*s/N + π*by'.val/N := by
    dsimp [polygonAngle,by']
    push_cast
    ring
  rw [ex,ey]
  exact same_group_separated _ _ _ _ diff _ lp hx hy

lemma single_gap {N : ℕ} {θ : ℝ} (lp : 0 < (L:ℝ)) (x y : Fin N) (s : ℝ)
    (ne : x ≠ y) (hx : (N:ℝ) < 4*L*sin θ) :
    1/(2*(L:ℝ)) < dist (latlon θ (polygonAngle N s x)) (latlon θ (polygonAngle N s y)) := by
  simpa only [Nat.cast_zero,zero_div,add_zero] using
    polygon_separate lp x y s 0 0 (by decide) (by decide) (by omega) hx hx

lemma paired_gap {N P : ℕ} {θ η : ℝ} (lp : 0 < (L:ℝ)) (x : Fin N) (y : Fin P) (s : ℝ)
    (eq : N = P) (hx : (N:ℝ) < 4*L*sin θ) (hy : (N:ℝ) < 4*L*sin η) :
    1/(2*(L:ℝ)) < dist (latlon θ (polygonAngle N s x)) (latlon η (polygonAngle P (s+1/2) y)) := by
  subst P
  simpa only [Nat.cast_zero,Nat.cast_one,zero_div,add_zero] using
    polygon_separate lp x y s 0 1 (by decide) (by decide) (by omega) hx hy

end
end SphericalDesigns.Construction.Counts
