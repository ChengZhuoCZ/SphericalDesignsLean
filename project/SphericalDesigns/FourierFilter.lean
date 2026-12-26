import SphericalDesigns.FourierInverse
namespace SphericalDesigns.Construction
noncomputable section

def blend (w:ℝ) (A B : ℂ × ℂ):ℂ × ℂ:=
  ⟨(w:ℂ)*A.1+(1-w:ℂ)*B.1,(w:ℂ)*A.2+(1-w:ℂ)*B.2⟩

lemma lin_blend (w r u:ℝ) (A B:ℂ × ℂ):
  linFrequency r u (blend w A B).1 (blend w A B).2 =
  (w:ℂ)*linFrequency r u A.1 A.2+(1-w:ℂ)*linFrequency r u B.1 B.2 :=by
  unfold linFrequency blend;ring
lemma blend_one (A B:ℂ × ℂ):blend 1 A B=A:=by ext <;> simp [blend]
lemma blend_zero (A B:ℂ × ℂ):blend 0 A B=B:=by ext <;> simp [blend]

def filter (a r x:ℝ) (w:ℝ→ℝ) (g:ℝ→ℂ) : ℂ × ℂ:=
  let u:=a*x
  blend (w x) (twoInverse r u (u-a) (g u) (g (u-a)))
    (twoInverse r (u+a) u (g (u+a)) (g u))

/-- A single blended multiplier enforces *every* required representative of
each frequency class on [-1/2,1/2], not only the principal frequency. -/
theorem filter_all_aliases (a r x:ℝ) (w:ℝ→ℝ) (g:ℝ→ℂ) (j:ℤ)
    (ha:1<a) (hr:r≠0) (hs:Real.sin (r*a)≠0)
    (hx:|x|≤1/2) (left:∀ u,u ≤ -(1/20) → w u=0) (right:∀ u,1/20 ≤ u → w u=1)
    (safe:1<a*(1-1/20)) (band:|a*x+j*a|≤1):
    let b:=filter a r x w g
    linFrequency r (a*x+j*a) b.1 b.2=g (a*x+j*a):=by
  let u:=a*x
  let A:=twoInverse r u (u-a) (g u) (g (u-a))
  let B:=twoInverse r (u+a) u (g (u+a)) (g u)
  have P:=twoInverse_both (u:=u) (p:=u-a) hr
    (by simpa only [show u-(u-a)=a by ring] using hs) (g u) (g (u-a))
  have Q:=twoInverse_both (u:=u+a) (p:=u) hr
    (by simpa only [add_sub_cancel_left] using hs) (g (u+a)) (g u)
  obtain ⟨xl,xr⟩:=abs_le.mp hx
  obtain ⟨bl,br⟩:=abs_le.mp band
  have a0:0<a:=by linarith
  have a1 : -(1:ℤ)≤j:=by
    by_contra hh
    have hj:j≤-2:=by omega
    have hR:(j:ℝ)≤-2:=by exact_mod_cast hj
    nlinarith [mul_le_mul_of_nonneg_right hR a0.le,mul_le_mul_of_nonneg_left xr a0.le]
  have a2 : j≤(1:ℤ):=by
    by_contra hh
    have hj:2≤j:=by omega
    have hR:2≤(j:ℝ):=by exact_mod_cast hj
    nlinarith [mul_le_mul_of_nonneg_right hR a0.le,mul_le_mul_of_nonneg_left xl a0.le]
  change linFrequency r (u+j*a) (blend (w x) A B).1 (blend (w x) A B).2=g (u+j*a)
  interval_cases j
  · have hx':1/20≤x:=by
      by_contra! hh
      norm_num at bl
      nlinarith [mul_lt_mul_of_pos_left hh a0]
    rw[right x hx',blend_one];simpa [A,sub_eq_add_neg] using P.2
  · norm_num
    rw[lin_blend,P.1,Q.2];ring
  · have hx':x≤ -(1/20):=by
      by_contra! hh
      norm_num at br
      nlinarith [mul_lt_mul_of_pos_left hh a0]
    rw[left x hx',blend_zero];simpa [B] using Q.1

end
end SphericalDesigns.Construction
