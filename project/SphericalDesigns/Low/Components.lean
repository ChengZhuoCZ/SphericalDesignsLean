import SphericalDesigns.Low.LocalEstimate

/-! The two real parts of a complex order are independent in the
signed form. This also fixes the normalization of the dual columns. -/
namespace SphericalDesigns.Construction.Low
open Finset Staggered SphericalDesigns.Mask.Tail SphericalDesigns.Polar MeridianFourier
noncomputable section
set_option maxHeartbeats 1050000

lemma solo_split (d q m : ℕ) (x y : ℂ) :
    solo d q m x y = solo d q m x.re y.re + solo d q m x.im y.im := by
  simp only [solo,siteNorm,Complex.sq_norm,Complex.normSq_apply,
    Complex.ofReal_re,Complex.ofReal_im]
  ring

lemma pair_split (d q m : ℕ) (u : Bool) (x y : ℂ) :
    pairScore d q m u x y =
    pairScore d q m u x.re y.re + pairScore d q m u x.im y.im := by
  simp only [pairScore,norm_div,div_pow,Complex.sq_norm,Complex.normSq_apply,
    Complex.ofReal_re,Complex.ofReal_im,Complex.sub_re,Complex.sub_im,
    Complex.add_re,Complex.add_im]
  ring

lemma signed_split (d q p m : ℕ) (x y z w : ℂ) :
    signedRow d q p m x y z w =
      signedRow d q p m x.re y.re z.re w.re + signedRow d q p m x.im y.im z.im w.im := by
  unfold signedRow
  split
  · rw [solo_split d q m x y,solo_split d p m z w]
    ring
  · rw [pair_split d q m true x z,pair_split d q m false y w]
    ring

variable {L n m k t : ℕ} {row : Fin 26} {a b : ℕ → ℝ}

def realPart (L : ℕ) (w : Fin (k+1) → ℂ) (j : Fin (k+1)) := (w j).re/L
def imagPart (L : ℕ) (w : Fin (k+1) → ℂ) (j : Fin (k+1)) := (w j).im/L

lemma vertical (m L : ℕ) (w : Fin (k+1) → ℂ) (x : ℝ) :
    (nativeV (m:=m) L (x/L) w).re = comp m L (realPart L w) false x ∧
    (nativeV (m:=m) L (x/L) w).im = comp m L (imagPart L w) false x := by
  simp only [comp,if_false,Bool.false_eq_true,north_eval,nativeV,weightedWave,
    Complex.real_smul,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,
    zero_mul,add_zero,zero_add,mul_zero,sub_zero,Complex.re_sum,Complex.im_sum,mul_sum,
    realPart,imagPart]
  constructor <;> apply sum_congr rfl <;> intro j _ <;> ring

lemma horizontal (m L : ℕ) (w : Fin (k+1) → ℂ) (x : ℝ) (hx : Real.sin (x/L) ≠ 0) :
    (nativeH (m:=m) L (x/L) w).re = comp m L (realPart L w) true x ∧
    (nativeH (m:=m) L (x/L) w).im = comp m L (imagPart L w) true x := by
  simp only [comp,if_true,east_eval _ hx,nativeH,weightedWave,
    Complex.real_smul,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,
    zero_mul,add_zero,zero_add,mul_zero,sub_zero,Complex.re_sum,Complex.im_sum,mul_sum,
    realPart,imagPart]
  constructor <;> apply sum_congr rfl <;> intro j _ <;> ring

lemma scaled_sum (lp : 0 < L) (m : ℕ) (w : Fin (k+1) → ℂ) :
    (L:ℝ)^2 * (2*∑ j, realPart L w j ^ 2) +
    (L:ℝ)^2 * (2*∑ j, imagPart L w j ^ 2) = nativeEnergy m k w := by
  have h : (L:ℝ) ≠ 0 := by exact_mod_cast lp.ne'
  rw [nativeEnergy,mixed_orthogonality]
  simp only [mul_sum,←sum_add_distrib,realPart,imagPart]
  apply sum_congr rfl
  intro j _
  rw [Complex.normSq_apply]
  field_simp

lemma nonpole (g : Counts.Grid L n row) {j : ℕ} (jn : j < n)
    {x : ℝ} (gap : |x-centerAt L (2*n+1) j| ≤ 9/10) :
    Real.sin (x/L) ≠ 0 := by
  obtain ⟨lo,hi⟩ := g.center_clear jn
  obtain ⟨e,f⟩ := abs_le.mp gap
  exact (Real.sin_pos_of_pos_of_lt_pi
    (div_pos (by linarith only [lo,e]) g.positive)
    ((div_lt_iff₀ g.positive).mpr (by linarith only [hi,f]))).ne'

theorem scores_eq (g : Counts.Grid L n row) (D : SiteBounds L n a b)
    (y : OscRows t) (j : Fin t) :
    let w := Orders.coeff y j
    Orders.scores L n (Counts.q L n row) (Counts.p L n row) a b y j =
      score L n row a b j.val (realPart L w) + score L n row a b j.val (imagPart L w) := by
  intro w
  rw [Orders.scores,score,score,←sum_add_distrib]
  apply sum_congr rfl
  intro u hu
  have lt := mem_range.mp hu
  obtain ⟨x,z⟩ := D.gaps u lt
  have va := vertical j.val L w (a u)
  have vb := vertical j.val L w (b u)
  have ha := horizontal j.val L w (a u) (nonpole g lt x)
  have hb := horizontal j.val L w (b u) (nonpole g lt z)
  rw [Orders.priced,signed_split]
  simp only [Orders.north,realRow,order]
  rw [va.1,va.2,vb.1,vb.2,ha.1,ha.2,hb.1,hb.2]

end
end SphericalDesigns.Construction.Low
