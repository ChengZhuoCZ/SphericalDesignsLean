import SphericalDesigns.Interval.ZonalStability

namespace SphereCert.Support

noncomputable def anisStep (c r t:ℝ) (z:ℂ) : ℂ :=
  ⟨c*z.re-r*z.im,t*z.re+c*z.im⟩

private theorem rawRotation {c r:ℝ} (h:c^2+r^2=1) (z:ℂ) :
    ‖anisStep c r r z‖=‖z‖ := by
  have eq : anisStep c r r z=(⟨c,r⟩:ℂ)*z := by
    apply Complex.ext <;> simp [anisStep,Complex.mul_re,Complex.mul_im] <;>ring
  have sn:=Complex.sq_norm (⟨c,r⟩:ℂ)
  simp only [Complex.normSq_apply] at sn
  have unit : ‖(⟨c,r⟩:ℂ)‖=1 := by nlinarith [norm_nonneg (⟨c,r⟩:ℂ)]
  rw[eq,norm_mul,unit,one_mul]

private theorem offNorm {r t ε:ℝ} (he:0≤ε) (hr:|r|≤ε) (ht:|t|≤ε) (z:ℂ) :
    ‖(⟨-r*z.im,t*z.re⟩:ℂ)‖≤ε*‖z‖ := by
  apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg he (norm_nonneg _))).mp
  rw[Complex.sq_norm,mul_pow,Complex.sq_norm,Complex.normSq_apply,Complex.normSq_apply]
  have h1 : (r*z.im)^2≤(ε*z.im)^2 := sq_le_sq.mpr (by
    simpa[abs_mul,abs_of_nonneg he] using mul_le_mul_of_nonneg_right hr (abs_nonneg z.im))
  have h2 : (t*z.re)^2≤(ε*z.re)^2 := sq_le_sq.mpr (by
    simpa[abs_mul,abs_of_nonneg he] using mul_le_mul_of_nonneg_right ht (abs_nonneg z.re))
  dsimp; nlinarith only [h1,h2]

private theorem nearNorm {c r t ε:ℝ} (he:0≤ε) (hc:|c|≤1)
    (hr:|r|≤ε) (ht:|t|≤ε) (z:ℂ) : ‖anisStep c r t z‖≤(1+ε)*‖z‖ := by
  have eq : anisStep c r t z = c • z + (⟨-r*z.im,t*z.re⟩:ℂ) := by
    apply Complex.ext <;> simp[anisStep,sub_eq_add_neg] <;> ring
  rw[eq]
  calc
    _ ≤ _ := norm_add_le _ _
    _ ≤ ‖z‖+ε*‖z‖ := add_le_add (by
      rw[norm_smul,Real.norm_eq_abs]
      simpa using mul_le_mul_of_nonneg_right hc (norm_nonneg z)) (offNorm he hr ht z)
    _ = _ := by ring

/-- For a post-turn divided recurrence a>0 with 0≤x<2a, use
b=a²−(x/2)² and w=max(√b,a ε). Both the true rotation and the thin turning
layer are controlled at fixed precision; this theorem never divides by q_j. -/
theorem afterTurningNorm {d a ε:ℝ} (ha:0<a) (hd:0≤d) (hda:d<a) (he:0<ε) (z:ℂ) :
    let b:=a^2-d^2
    let w:=max (Real.sqrt b) (a*ε)
    ‖anisStep (d/a) (w/a) (b/(a*w)) z‖≤(1+ε)*‖z‖ := by
  dsimp only
  let b:=a^2-d^2
  have hb:0<b := by dsimp[b]; nlinarith only [mul_pos (sub_pos.mpr hda) (add_pos_of_pos_of_nonneg ha hd)]
  have hrt:=Real.sq_sqrt hb.le
  have hsp:=Real.sqrt_pos.mpr hb
  change ‖anisStep (d/a) (max (Real.sqrt b) (a*ε)/a)
      (b/(a*max (Real.sqrt b) (a*ε))) z‖≤(1+ε)*‖z‖
  rcases le_total (a*ε) (Real.sqrt b) with hl|hr
  · rw[max_eq_left hl]
    have eq : b/(a*Real.sqrt b) = Real.sqrt b/a := by
      field_simp [ha.ne',hsp.ne']; nlinarith only [hrt]
    have un : (d/a)^2+(Real.sqrt b/a)^2=1 := by
      rw[div_pow,div_pow,hrt,←add_div];dsimp[b];field_simp;ring
    rw[eq,rawRotation un];nlinarith [mul_nonneg he.le (norm_nonneg z)]
  · rw[max_eq_right hr]
    have mulpos:=mul_pos ha he
    apply nearNorm he.le
    · rw[abs_of_nonneg (div_nonneg hd ha.le)];exact (div_le_one ha).mpr hda.le
    · rw[abs_of_nonneg (div_nonneg mulpos.le ha.le)]; exact le_of_eq (by field_simp)
    · rw[abs_of_nonneg (div_nonneg hb.le (mul_nonneg ha.le mulpos.le))]
      apply (div_le_iff₀ (mul_pos ha mulpos)).mpr
      have bnd:= (sq_le_sq₀ hsp.le mulpos.le).mpr hr
      nlinarith only [bnd,hrt]

#print axioms afterTurningNorm
end SphereCert.Support
