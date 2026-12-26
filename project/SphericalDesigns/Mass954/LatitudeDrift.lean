import SphericalDesigns.TransitionGeometry
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Set
noncomputable section
set_option maxHeartbeats 1600000
/-- Colatitude of exp(u/L): a is the oriented south component divided by
|u|. The east component's sign drops out of the height of the new point. -/
def movedZ (θ a r:ℝ):ℝ:=cos θ*cos r-(a*sin θ)*sin r
def movedθ (θ a r:ℝ):ℝ:=arccos (movedZ θ a r)
lemma enclosed_Z{θ a r:ℝ}(ar:|a|≤1)(rp:0≤r)(hp:r≤θ)(hl:θ+r≤π):
 cos (θ+r)≤movedZ θ a r ∧ movedZ θ a r≤cos (θ-r):=by
 have st:0≤sin θ:=sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
 have sr:0≤sin r:=sin_nonneg_of_nonneg_of_le_pi rp (by linarith)
 rcases abs_le.mp ar with ⟨al,ah⟩
 have u:=mul_le_mul_of_nonneg_right ah (mul_nonneg st sr)
 have v:=mul_le_mul_of_nonneg_right al (mul_nonneg st sr)
 unfold movedZ;rw[cos_add,cos_sub];constructor <;> nlinarith only [u,v]
theorem enclosed_θ{θ a r:ℝ}(ar:|a|≤1)(rp:0≤r)(hp:r≤θ)(hl:θ+r≤π):
 θ-r≤movedθ θ a r ∧ movedθ θ a r≤θ+r:=by
 have h:=enclosed_Z ar rp hp hl
 have x:=arccos_le_arccos h.1
 have y:=arccos_le_arccos h.2
 rw[arccos_cos (by linarith) hl] at x;rw[arccos_cos (by linarith) (by linarith)] at y
 exact ⟨y,x⟩
lemma true_moved_cos {θ a r:ℝ}(ar:|a|≤1)(rp:0≤r)(hp:r≤θ)(hl:θ+r≤π):
 cos (movedθ θ a r)=movedZ θ a r:=by
 have h:=enclosed_Z ar rp hp hl
 exact cos_arccos ((neg_one_le_cos _).trans h.1) (h.2.trans (cos_le_one _))
lemma sin_minus_id (x:ℝ):|sin x-x|≤|x|^3/6:=by
 have f(t:ℝ)(h:0≤t):|sin t-t|≤t^3/6:=by
  rw[abs_of_nonpos (sub_nonpos.mpr (Real.sin_le h))]
  linarith [Transition.Geom.sin_after_cubic h]
 by_cases hx:0≤x
 · simpa [abs_of_nonneg hx] using f x hx
 · have m:=f (-x) (by linarith)
   rw[sin_neg,show -sin x- -x= -(sin x-x) by ring,abs_neg] at m
   simpa [abs_of_neg (lt_of_not_ge hx)] using m
/-- Comparison with the first-order meridional prediction, keeping its shared
signed slope. Bounding both cosines separately would lose the factor 1/2. -/
lemma Z_linear_error {θ a r:ℝ}(A:|a|≤1)(p:0≤r)(h:r≤1):
 |movedZ θ a r-cos (θ+a*r)|≤r^2/2+r^3/3:=by
 have ar:|a*r|≤r:=by rw[abs_mul,abs_of_nonneg p];simpa using mul_le_mul_of_nonneg_right A p
 have mc:cos r≤cos (a*r):=by rw[←Real.cos_abs (a*r)];exact cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_gt_three]) ar
 have e:|cos r-cos (a*r)|≤r^2/2:=by rw[abs_of_nonpos (sub_nonpos.mpr mc)];linarith [cos_le_one (a*r),one_sub_sq_div_two_le_cos (x:=r)]
 have ea:|sin (a*r)-a*r|≤r^3/6:= (sin_minus_id _).trans (by gcongr)
 have eb:|a*(sin r-r)|≤r^3/6:=by
  rw[abs_mul];simpa [abs_of_nonneg p] using mul_le_mul A (sin_minus_id r) (abs_nonneg _) zero_le_one
 have ep:|sin (a*r)-a*sin r|≤r^3/3:=by
  rw[show sin (a*r)-a*sin r=(sin (a*r)-a*r)-a*(sin r-r) by ring]
  linarith only[abs_sub (sin (a*r)-a*r) (a*(sin r-r)),ea,eb]
 have cx:|cos θ|≤1:=abs_le.mpr ⟨neg_one_le_cos _,cos_le_one _⟩
 have sx:|sin θ|≤1:=abs_le.mpr ⟨neg_one_le_sin _,sin_le_one _⟩
 have c0:=mul_le_mul cx e (abs_nonneg _) zero_le_one
 have s0:=mul_le_mul sx ep (abs_nonneg _) zero_le_one
 rw[movedZ,cos_add,show cos θ*cos r-a*sin θ*sin r-(cos θ*cos (a*r)-sin θ*sin (a*r))
    =cos θ*(cos r-cos (a*r))+sin θ*(sin (a*r)-a*sin r) by ring]
 apply (abs_add_le ..).trans
 rw[abs_mul,abs_mul];linarith only[c0,s0]
lemma sin_cap_lower {x η:ℝ}(p:0≤η)(f:η≤x)(g:x≤π-η):sin η≤sin x:=by
 by_cases l:x≤π/2
 · exact sin_le_sin_of_le_of_le_pi_div_two (by linarith[Real.pi_pos]) l f
 · rw[←sin_pi_sub x];exact sin_le_sin_of_le_of_le_pi_div_two (by linarith[Real.pi_pos]) (by linarith) (by linarith)
lemma cos_inverse_lip {u v η:ℝ}(p:0≤η)(ul:η≤u)(uh:u≤π-η)(vl:η≤v)(vh:v≤π-η):
 sin η*|u-v|≤|cos u-cos v|:=by
 have aux(x y:ℝ)(xl:η≤x)(yh:y≤π-η)(xy:x<y):sin η*(y-x)≤cos x-cos y:=by
  obtain ⟨z,hz,zv⟩:=exists_hasDerivAt_eq_slope cos (fun z=> -sin z) xy continuous_cos.continuousOn (fun z _=>hasDerivAt_cos z)
  have frac: (-sin z)*(y-x)=cos y-cos x:= (eq_div_iff (sub_ne_zero.mpr xy.ne')).mp zv
  have v0:=mul_le_mul_of_nonneg_right (sin_cap_lower p (xl.trans hz.1.le) (hz.2.le.trans yh)) (sub_nonneg.mpr xy.le)
  linarith only [v0,frac]
 rcases lt_trichotomy u v with h|h|h
 · have t:=aux u v ul vh h
   rw[abs_of_neg (sub_neg.mpr h),abs_of_nonneg (sub_nonneg.mpr (cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) h.le))]
   linarith only [t]
 · simp[h]
 · have t:=aux v u vl uh h
   rw[abs_of_pos (sub_pos.mpr h),abs_of_nonpos (sub_nonpos.mpr (cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) h.le))]
   linarith only[t]
/-- Every physical latitude, not assuming geodesics are meridional. This
single 0.13 coefficient suffices also for the actual 504-row box test. -/
theorem actual_geodesic_drift {L θ a R:ℝ}(hL:950≤L)(hp:0≤R)(hr:R≤85/1000)
 (ha:|a|≤1)(lo:43/10≤L*θ)(hi:43/10≤L*(π-θ)):
 |L*(movedθ θ a (R/L)-θ)-a*R|≤(13/100)*R^2:=by
 have Lp:0<L:=by linarith
 let r:=R/L
 let η:ℝ:=(42/10)/L
 have rp:0≤r:=div_nonneg hp Lp.le
 have ru:r≤1/1000:=by dsimp[r];rw[div_le_iff₀ Lp];linarith
 have ep:0≤η:=div_nonneg (by norm_num) Lp.le
 have e1:η≤1/100:=by dsimp[η];rw[div_le_iff₀ Lp];linarith
 have re:r*L=R:=div_mul_cancel₀ _ Lp.ne'
 have en:η*L=42/10:=div_mul_cancel₀ _ Lp.ne'
 have p1:η≤θ-r:= (mul_le_mul_iff_left₀ Lp).mp (by nlinarith only [re,en,lo,hr])
 have p2:θ+r≤π-η:=(mul_le_mul_iff_left₀ Lp).mp (by nlinarith only [re,en,hi,hr])
 have lower:r≤θ:=by linarith
 have upper:θ+r≤π:=by linarith
 have co:=enclosed_θ ha rp lower upper
 have sq:=true_moved_cos ha rp lower upper
 have move:|a*r|≤r:=by rw[abs_mul,abs_of_nonneg rp];simpa using mul_le_mul_of_nonneg_right ha rp
 have ⟨ml,mu⟩:=abs_le.mp move
 have t:=cos_inverse_lip ep (p1.trans co.1) (co.2.trans p2) (show η≤θ+a*r by linarith) (show θ+a*r≤π-η by linarith)
 rw[sq] at t
 have z:=t.trans (Z_linear_error ha rp (by linarith))
 have e2:η^2≤(1/100:ℝ)^2:=pow_le_pow_left₀ ep e1 2
 have e3:η^3≤η*(1/100:ℝ)^2:=by nlinarith only[mul_le_mul_of_nonneg_left e2 ep]
 have es:4≤L*sin η:=by
  have ss:=Transition.Geom.sin_after_cubic ep
  have v:=mul_le_mul_of_nonneg_left ss Lp.le
  have q:=mul_le_mul_of_nonneg_left e3 Lp.le
  nlinarith only [v,q,en]
 have er:r^3≤r^2*(1/1000:ℝ):=by nlinarith only [mul_le_mul_of_nonneg_left ru (sq_nonneg r)]
 let xx:=movedθ θ a r-(θ+a*r)
 have ee:4*|xx|≤L*(r^2/2+r^3/3):=by
  have vz:=mul_le_mul_of_nonneg_left z Lp.le
  have vs:=mul_le_mul_of_nonneg_right es (abs_nonneg xx)
  dsimp only[xx] at vs ⊢;nlinarith only [vz,vs]
 have dr:L*(movedθ θ a r-θ)-a*R = L*xx:=by dsimp only[xx];nlinarith only [congrArg (fun t:ℝ=>a*t) re]
 change |L*(movedθ θ a r-θ)-a*R|≤_
 rw[dr,abs_mul,abs_of_pos Lp]
 have eq:R^2=r^2*L^2:=by rw[←re];ring
 rw[eq]
 have ss:L*(r^2/2+r^3/3)≤L*(51/100*r^2):=mul_le_mul_of_nonneg_left (by nlinarith only [er,sq_nonneg r]) Lp.le
 nlinarith only [mul_le_mul_of_nonneg_left (ee.trans ss) Lp.le,mul_nonneg (sq_nonneg r) (sq_nonneg L)]
#print axioms actual_geodesic_drift
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
