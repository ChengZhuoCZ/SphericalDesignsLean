import SphericalDesigns.TransitionGeometry
namespace SphericalDesigns.Construction.Transition.Geom
open SphereCert.Support Real
structure Raw where
  xl:ℤ
  xu:ℤ
  yl:ℤ
  yu:ℤ
deriving Repr, DecidableEq
namespace Raw
def mx (r:Raw) :ℤ:=max |r.xl| |r.xu|
def zm (r:Raw)(m:ℤ):ℚ:=r.mx/(1000000*(m:ℚ))
def vl (r:Raw)(m:ℤ):ℚ:=r.yl/(1000000*(m:ℚ))
def vu (r:Raw)(m:ℤ):ℚ:=r.yu/(1000000*(m:ℚ))
def threshold (d:ℕ):ℚ:=if d=0 then 8/100 else if d=1 then 25/100 else if d=2 then 68/100 else if d=3 then 86/100 else 9/10
def checkCell (r:Raw)(m:ℤ)(d:ℕ):Prop:=
  0<m ∧ r.xl≤r.xu ∧ r.yl≤r.yu ∧
  (d≥21 → (r.xl= -r.xu ∧ r.yl= -r.yu)) ∧
  r.zm m<threshold d ∧ (if d=0 then (r.yl=0 ∧ r.yu=0) else
  1/4000<1/4+2*r.vl m-(r.zm m)^2 ∧
  1/4+2*r.vu m<65/100 ∧
  1/4+2*r.vu m<(threshold d-r.zm m)^2)
instance (r:Raw)(m:ℤ)(d:ℕ):Decidable (r.checkCell m d):=by unfold checkCell; infer_instance

/-- Actual coordinates X,Y in the declared millionth-unit cell; m0 is a lower
mass if the row is centered and the exact specified mass in the inner rows. -/
def represented (r:Raw) (X Y:ℝ):Prop:=
  (r.xl:ℝ)≤10^6*X ∧ 10^6*X≤(r.xu:ℝ) ∧ (r.yl:ℝ)≤10^6*Y ∧ 10^6*Y≤(r.yu:ℝ)

theorem normalize (r:Raw){m0:ℤ}{m X Y:ℝ}{d:ℕ}(h:r.checkCell m0 d)
    (inside:r.represented X Y)(hm:(m0:ℝ)≤m)(exactMass:d<21→m=(m0:ℝ)):
    |X/m|≤(r.zm m0:ℝ) ∧ (r.vl m0:ℝ)≤Y/m ∧ Y/m≤(r.vu m0:ℝ):=by
  obtain ⟨pos,_,_,symm,_,_⟩:=h
  obtain ⟨A,B,C,D⟩:=inside
  have mp:(0:ℝ)<m0:=by exact_mod_cast pos
  have p:=mp.trans_le hm
  have ma: |X|≤(r.mx:ℝ)/1000000:=by
    have al:(-(r.mx:ℝ))≤(r.xl:ℝ):=by
      exact_mod_cast (show -r.mx≤r.xl from (abs_le.mp (le_max_left |r.xl| |r.xu|)).1)
    have au:(r.xu:ℝ)≤r.mx:=by exact_mod_cast ((le_abs_self r.xu).trans (le_max_right _ _))
    rw[abs_le];constructor <;> linarith
  have mx:0≤(r.mx:ℝ):=by exact_mod_cast ((abs_nonneg _).trans (le_max_left |r.xl| |r.xu|))
  have vlow:(r.yl:ℝ)/1000000≤Y:=by linarith
  have vhi:Y≤(r.yu:ℝ)/1000000:=by linarith
  have ratCast (v:ℤ):((v/(1000000*(m0:ℚ)):ℚ):ℝ)=((v:ℝ)/1000000)/(m0:ℝ):=by push_cast;ring
  rw[Raw.zm,Raw.vl,Raw.vu,ratCast,ratCast,ratCast,abs_div,abs_of_pos p]
  refine ⟨(div_le_div_of_nonneg_right ma p.le).trans (div_le_div_of_nonneg_left (by positivity) mp hm),?_⟩
  by_cases small:d<21
  · rw[exactMass small]
    exact ⟨div_le_div_of_nonneg_right vlow mp.le,div_le_div_of_nonneg_right vhi mp.le⟩
  · have sy:=symm (by omega)
    have good:(r.yl:ℝ)≤0 ∧ 0≤(r.yu:ℝ):=by
      have h2:r.yl ≤ r.yu :=by exact_mod_cast (show (r.yl:ℝ)≤r.yu from C.trans D)
      exact_mod_cast (show r.yl≤0 ∧ 0≤r.yu by omega)
    constructor
    · calc _≤((r.yl:ℝ)/1000000)/m:=by rw[div_le_div_iff₀ mp p];exact mul_le_mul_of_nonpos_left hm (by linarith[good.1])
           _≤_:=div_le_div_of_nonneg_right vlow p.le
    · exact (div_le_div_of_nonneg_right vhi p.le).trans (div_le_div_of_nonneg_left (by linarith[good.2]) mp hm)

theorem physical (r:Raw){m0:ℤ}{m X Y:ℝ}{d:ℕ}(h:r.checkCell m0 d)(hd:0<d)
    (inside:r.represented X Y)(hm:(m0:ℝ)≤m)(exactMass:d<21→m=(m0:ℝ)):
    let z:=X/m;let v:=Y/m;let s2:=1/4+2*v-z^2
    1/4000<s2 ∧ s2<65/100 ∧ |z|+Real.sqrt s2<(threshold d:ℝ):=by
  obtain ⟨z,vl,vu⟩:=normalize r h inside hm exactMass
  obtain ⟨_,_,_,_,zb,rest⟩:=h
  simp only [if_neg (by omega:d≠0)] at rest
  obtain ⟨low,hi,spread⟩:=rest
  have zl:0≤(r.zm m0:ℝ):=(abs_nonneg _).trans z
  have zs: (X/m)^2≤(r.zm m0:ℝ)^2:=by simpa only[sq_abs] using (sq_le_sq₀ (abs_nonneg _) zl).mpr z
  have a:(1/4000:ℝ)<1/4+2*(r.vl m0:ℝ)-(r.zm m0:ℝ)^2 := by
    have hq := (Rat.cast_lt (K:=ℝ)).2 low
    push_cast at hq
    exact hq
  have b:(1/4:ℝ)+2*(r.vu m0:ℝ)<65/100 := by
    have hq := (Rat.cast_lt (K:=ℝ)).2 hi
    push_cast at hq
    exact hq
  have c:(1/4:ℝ)+2*(r.vu m0:ℝ)<((threshold d:ℝ)-(r.zm m0:ℝ))^2 := by
    have hq := (Rat.cast_lt (K:=ℝ)).2 spread
    push_cast at hq
    exact hq
  have t:(r.zm m0:ℝ)<(threshold d:ℝ):=by exact_mod_cast zb
  dsimp only
  refine ⟨by linarith,by nlinarith[sq_nonneg (X/m)],?_⟩
  have g:Real.sqrt (1/4+2*(Y/m)-(X/m)^2)<(threshold d:ℝ)-(r.zm m0:ℝ):=
    (Real.sqrt_lt' (by linarith)).mpr (by nlinarith[sq_nonneg (X/m)])
  linarith
end Raw
end SphericalDesigns.Construction.Transition.Geom
