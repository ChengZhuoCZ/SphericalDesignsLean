import SphericalDesigns.TransitionBoxIndex
namespace SphericalDesigns.Construction.Transition.Geom
open Real
namespace Raw
def aY (r:Raw)(m:ℤ):ℚ:=max (-(r.vl m)) (r.vu m)
def monomialCell (r:Raw)(m:ℤ)(d:ℕ):Prop:=
  r.zm m<9/10 ∧ (if d=0 then r.zm m<8/100 else
   1/4+2*r.aY m+(r.zm m)^2<(9/10-r.zm m)^2) ∧
  (d=40 → 680<m ∧
    (1002/1000)^2*(1/4+2*r.vu m)<(62/100-r.zm m)^2 ∧ r.zm m<62/100) ∧
  (d=125 → 1900<m ∧ r.mx<10^7 ∧ max |r.yl| |r.yu|<22*10^6 ∧
    (1901/1899)*(1/4+2*r.vu m)<(6/10-r.zm m)^2 ∧ r.zm m<6/10)
instance (r:Raw)(m:ℤ)(d:ℕ):Decidable (r.monomialCell m d):=by unfold monomialCell;infer_instance
/-- The absolute coefficient majorant from p.9, including the pinned level at
which the second moment is a function of z and is not the stored Y-coordinate. -/
theorem monomial_scale (r:Raw){m0:ℤ}{m X Y:ℝ}{d:ℕ}
    (h:r.checkCell m0 d)(more:r.monomialCell m0 d)(inside:r.represented X Y)
    (hm:(m0:ℝ)≤m)(exactMass:d<21→m=(m0:ℝ)):
    let z:=X/m;let v:=if d=0 then (z^2-(1/4))/2 else Y/m
    |z|+sqrt (1/4+2*|v|+z^2)<9/10:=by
  obtain ⟨z,lo,hi⟩:=normalize r h inside hm exactMass
  obtain ⟨zm,main,_,_⟩:=more
  have zm':(r.zm m0:ℝ)<9/10:=by have W:=(Rat.cast_lt (K:=ℝ)).2 zm;push_cast at W;exact W
  have zs:(X/m)^2≤(r.zm m0:ℝ)^2:=by
    simpa only[sq_abs] using (sq_le_sq₀ (abs_nonneg _) ((abs_nonneg _).trans z)).mpr z
  dsimp only
  by_cases hd:d=0
  · simp only[if_pos hd] at main ⊢
    have Z:(r.zm m0:ℝ)<8/100:=by have W:=(Rat.cast_lt (K:=ℝ)).2 main;push_cast at W;exact W
    have A:|X/m|<8/100:=z.trans_lt Z
    have Z2:(X/m)^2<(8/100:ℝ)^2:=by simpa only[sq_abs] using (sq_lt_sq₀ (abs_nonneg _) (by norm_num)).mpr A
    rw[abs_of_nonpos (show ((X/m)^2-1/4)/2≤0 by linarith)]
    have bd:sqrt (1/4+2*(-(((X/m)^2-1/4)/2))+(X/m)^2)<8/10:=(Real.sqrt_lt' (by norm_num)).mpr (by linarith)
    linarith
  · simp only[if_neg hd] at main ⊢
    have vu: |Y/m|≤(r.aY m0:ℝ):=by
      unfold aY;push_cast;rw[abs_le];exact ⟨by linarith [(le_max_left (-(r.vl m0:ℝ)) (r.vu m0:ℝ))], hi.trans (le_max_right _ _)⟩
    have W:=(Rat.cast_lt (K:=ℝ)).2 main;push_cast at W
    have e:sqrt (1/4+2*|Y/m|+(X/m)^2)<9/10-(r.zm m0:ℝ):=
      (sqrt_lt' (by linarith)).mpr (by linarith)
    linarith
end Raw
end SphericalDesigns.Construction.Transition.Geom
