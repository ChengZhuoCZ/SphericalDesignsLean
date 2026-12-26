import SphericalDesigns.LatitudeNullCenters
namespace SphericalDesigns.Construction.Latitude.Kernel.PoleNormalization
open Real
noncomputable section
set_option maxHeartbeats 500000
def direct(d b u v:ℝ):ℝ:=(u-v*(b/d))/(d-b*(b/d))
def remote(d b u v:ℝ):ℝ:=direct d b v u
theorem den_ne{d b:ℝ}(h:|b| < |d|):d-b*(b/d)≠0:=by
 have hp:0 < |d|:=(abs_nonneg b).trans_lt h
 have dn:=abs_pos.mp hp
 intro e
 have x:=mul_self_lt_mul_self (abs_nonneg _) h;change |b| * |b| < |d| * |d| at x
 have eq:d^2=b^2:=by field_simp at e;linear_combination e
 nlinarith [sq_abs b,sq_abs d]
theorem diagonal{d b:ℝ}(h:|b| < |d|):direct d b d b=1:=by
 unfold direct;exact div_self (den_ne h)
theorem offdiag{d b:ℝ}(h:|b| < |d|):direct d b b d=0:=by
 have di:=abs_pos.mp ((abs_nonneg b).trans_lt h)
 unfold direct;rw[show d*(b/d)=b by field_simp,sub_self,zero_div]
theorem factor_sym(d b u v:ℝ):remote d b u v=direct d b v u:=rfl
def patch(d b X Y U V:ℝ):ℝ:=direct d b X Y*U+remote d b X Y*V
theorem two_endpoints{d b:ℝ}(h:|b| < |d|)(U V:ℝ):
  patch d b d b U V=U ∧ patch d b b d U V=V:=by
 simp[patch,remote,diagonal h,offdiag h]
theorem anchor_consistency{d b:ℝ}(h:|b| < |d|)(X₀ X₁ target₀ target₁:ℝ):
 X₀+patch d b d b (target₀-X₀) (target₁-X₁)=target₀ ∧
 X₁+patch d b b d (target₀-X₀) (target₁-X₁)=target₁:=by
 obtain ⟨u,v⟩:=two_endpoints h (target₀-X₀) (target₁-X₁)
 rw[u,v];constructor <;>ring
#print axioms anchor_consistency
end
end SphericalDesigns.Construction.Latitude.Kernel.PoleNormalization
