import SphericalDesigns.RightInverse
open scoped InnerProductSpace
namespace SphericalDesigns
noncomputable section
variable {E F W:Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  [NormedAddCommGroup W] [InnerProductSpace ℝ W]

/-- Douglas-type pointwise inverse comparison. If a factor L of the lower
Gram comparison admits a right inverse Q, then the genuine least-norm
inverse of J is no worse on *each given vector* than the matching Q solve.
This is stronger than dividing all components by the worst singular value. -/
theorem weighted_right_inverse
    (J:E→L[ℝ]F) (K:F→L[ℝ]E) (L:W→L[ℝ]F) (D:F→L[ℝ]W) (Q:F→L[ℝ]W)
    (adj:∀x y,⟪K y,x⟫_ℝ=⟪y,J x⟫_ℝ)
    (adjL:∀x y,⟪D y,x⟫_ℝ=⟪y,L x⟫_ℝ)
    (inverse:∀z,L (Q z)=z) (compare:∀y,‖D y‖≤‖K y‖) :
    ∃ R:F→L[ℝ]E, (∀z,J (R z)=z) ∧ (∀z,‖R z‖≤‖Q z‖) :=by
  let G:=J.toLinearMap.comp K.toLinearMap
  have ident (y:F):‖K y‖^2=⟪y,G y⟫_ℝ:=(real_inner_self_eq_norm_sq (K y)).symm.trans (adj _ _)
  have hG0 (y:F) (h:G y=0):y=0:=by
    have id:=ident y;rw[h,inner_zero_right] at id
    have k:‖K y‖=0:=by nlinarith [norm_nonneg (K y)]
    have dy:D y=0:=norm_eq_zero.mp (le_antisymm ((compare y).trans_eq k) (norm_nonneg _))
    have o:=adjL (Q y) y
    rw[dy,inner_zero_left,inverse,real_inner_self_eq_norm_sq] at o
    apply norm_eq_zero.mp
    nlinarith [norm_nonneg y]
  have hG:Function.Injective G:=by
    intro a b e;apply sub_eq_zero.mp;apply hG0;rw[map_sub,e,sub_self]
  let U:=LinearEquiv.ofBijective G ⟨hG,LinearMap.injective_iff_surjective.mp hG⟩
  let R:=K.comp U.symm.toLinearMap.toContinuousLinearMap
  have hg (z:F):G (U.symm z)=z:=U.apply_symm_apply z
  refine ⟨R,hg,?_⟩
  intro z
  let y:=U.symm z
  have e:‖K y‖^2=⟪D y,Q z⟫_ℝ:=by rw[ident,hg,adjL,inverse]
  have a:=real_inner_le_norm (D y) (Q z)
  have b:=mul_le_mul_of_nonneg_right (compare y) (norm_nonneg (Q z))
  change ‖K y‖≤‖Q z‖
  by_cases n:‖K y‖=0
  · rw[n];exact norm_nonneg _
  · have v:0<‖K y‖:=lt_of_le_of_ne (norm_nonneg _) (Ne.symm n)
    apply (mul_le_mul_iff_right₀ v).mp
    simpa only[←sq,e] using a.trans b
end
end SphericalDesigns
