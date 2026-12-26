import SphericalDesigns.Transform.Floor
import SphericalDesigns.Transform.Constants

namespace SphericalDesigns.Construction.Transform
open Real Finset Stencil Latitude Kernel Operator Bridge SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536

lemma dft_congr {u v : ℕ → ℂ} (e : ∀ j < 512, u j = v j) (k : ℤ) :
    dft u k = dft v k := by
  apply congrArg (fun y : ℝ => y/512)
  exact sum_congr rfl (fun j hj => by rw [e j (mem_range.mp hj)])

lemma dft_scale (d : ℝ) (u : ℕ → ℂ) (k : ℤ) :
    dft (fun j => (d:ℂ)*u j) k = d*dft u k := by
  simp only [dft,mul_assoc,Complex.re_ofReal_mul,← mul_sum]
  ring

lemma dft_combine (d : ℝ) (u v : ℕ → ℂ) (k : ℤ) :
    dft (fun j => u j+(d:ℂ)*v j) k = dft u k + d*dft v k := by
  simp only [dft,add_mul,Complex.add_re,mul_assoc,Complex.re_ofReal_mul,sum_add_distrib,← mul_sum]
  ring

def poly (d : ℝ) (v : ℕ → ℝ) := v 0+d*(v 1+d*(v 2+d*v 3))

lemma dft_horner (d : ℝ) (f : ℕ → ℕ → ℂ) (k : ℤ) :
    dft (fun j => horner d (fun r => f r j)) k = poly d (fun r => dft (f r) k) := by
  simp only [horner,poly,dft_combine]

lemma poly_close {x y : ℕ → ℝ} {d : ℝ} (u : |d| ≤ 11/10000)
    (h : ∀ j < 4, |x j-y j| ≤ 32/10^12) : |poly d x-poly d y| ≤ 4/10^11 := by
  have e {j : ℕ} (hj : j < 4) {a b : ℝ} (p : |a-b| ≤ 4/10^11) :
      |(x j+d*a)-(y j+d*b)| ≤ 4/10^11 := by
    rw [add_sub_add_comm,←mul_sub]
    refine (abs_add_le ..).trans ?_
    rw [abs_mul]
    linarith only [h j hj,mul_le_mul u p (abs_nonneg _) (by norm_num)]
  exact e (by decide) (e (by decide) (e (by decide) ((h 3 (by decide)).trans (by norm_num))))

variable {L n : ℕ} {i : Fin 26} {k : ℤ}

def fitted (Y : Flat) (a : ℝ) (s : Bool) (l : Kind) (k : ℤ) :=
  poly (gap a) (fun j => value (Y l s j) k)

lemma fitted_error (g : Counts.Grid L n i) (s : Bool) (l : Kind) (q : |k| ≤ 128)
    {X : Data} (h : Range X 0 512) {Y : Flat} (v : Transformed Y X)
    (p : Pass k (get (k+128).toNat)) :
    |dft (fun j => reduced (Stencil.wave (ratio L n)) s (grid j) l) k -
      fitted Y (ratio L n) s l k| ≤ 1/10^10 := by
  let a := ratio L n
  let f := Stencil.sample l s
  let b := dft (fun j => horner (gap a) (fun r => f r j)) k
  have r := gap_bound g
  have z : |dft (fun j => reduced (Stencil.wave a) s (grid j) l) k - b| ≤ 6/10^11 := by
    exact dft_dist (fun j hj => fit s r (abs_le.mp (range_grid hj)) l) k
  have t : |b - fitted Y a s l k| ≤ 4/10^11 := by
    unfold b fitted
    rw [dft_horner]
    apply poly_close r
    intro j hj
    exact (rounded_error (v l s j hj) q p (fun _ hu => Stencil.data_ok h l s j hj hu)).trans
      (by norm_num)
  exact (abs_sub_le _ b _).trans ((add_le_add z t).trans (by norm_num))

lemma physical (g : Counts.Grid L n i) (s : Bool) (l : Kind) (q : |k| ≤ 128)
    {X : Data} (h : Range X 0 512) {Y : Flat} (v : Transformed Y X)
    (p : Pass k (get (k+128).toNat)) :
    |(physCoeff (fn L n l s) k).re -
      factor (ratio L n) (mesh L (2*n+1)) l * fitted Y (ratio L n) s l k| ≤ 13/10^10 := by
  let a := ratio L n
  let m := mesh L (2*n+1)
  let u := fun j => reduced (Stencil.wave a) s (grid j) l
  obtain ⟨ap,au,_,d⟩ := params g
  have b := factor_bound ap au d g.mesh_product.1.le (by linarith only [g.spacing.2]) l
  have e : dft (fun j => blendF (fn L n l s) (grid j)) k = factor a m l*dft u k := by
    rw [←dft_scale]
    apply dft_congr
    exact fun j hj => as_reduced s m l ap (by linarith only [d]) (abs_le.mp (range_grid hj))
  have w := (tails g l s).approx (regular g l s) ((series g l).absSum s) q
  rw [e] at w
  refine (abs_sub_le _ _ _).trans ((add_le_add w ?_).trans
    (show err (major l) + 12*(1/10^10) ≤ 13/10^10 by linarith only [err_major l]))
  rw [←mul_sub,abs_mul]
  exact mul_le_mul b (fitted_error g s l q h v p) (abs_nonneg _) (by norm_num)

end
end SphericalDesigns.Construction.Transform
