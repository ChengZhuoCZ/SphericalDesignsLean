import SphericalDesigns.LowExamples
import Mathlib.Topology.Order.IntermediateValue
namespace SphericalDesigns.Polar
noncomputable section
open Set

theorem root_between {f:ℝ→ℝ} (hf:Continuous f) {a b:ℝ} (hab:a≤b)
    (h:f a≤0 ∧ 0≤f b ∨ f b≤0 ∧ 0≤f a) : ∃ x∈Icc a b, f x=0 :=by
  rcases h with h|h
  · exact intermediate_value_Icc hab hf.continuousOn h
  · exact intermediate_value_Icc' hab hf.continuousOn h

def cubic (p q r x:ℝ):ℝ:=x^3-p*x^2+q*x-r
theorem cubic_moments {p q r a b c:ℝ} (hab:a<b) (hbc:b<c)
    (A:cubic p q r a=0) (B:cubic p q r b=0) (C:cubic p q r c=0) :
    a+b+c=p ∧ a^2+b^2+c^2=p^2-2*q ∧ a^3+b^3+c^3=p^3-3*p*q+3*r :=by
  unfold cubic at A B C
  have div1 {x y:ℝ} (hx:x^3-p*x^2+q*x-r=0) (hy:y^3-p*y^2+q*y-r=0) (h:x<y):
      x^2+x*y+y^2-p*(x+y)+q=0:=by
    apply (mul_eq_zero.mp (show (x-y)*(x^2+x*y+y^2-p*(x+y)+q)=0 by linear_combination hx-hy)).resolve_left
    exact sub_ne_zero.mpr h.ne
  have ab:=div1 A B hab
  have bc:=div1 B C hbc
  have h1:a+b+c=p:=by
    have hmul : (a-c)*(a+b+c-p)=0 :=by linear_combination ab-bc
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (sub_ne_zero.mpr (hab.trans hbc).ne))
  have h2:a*b+a*c+b*c=q:=by rw[←h1] at ab;linear_combination -ab
  have h3:a*b*c=r:=by rw[←h1,←h2] at A;linear_combination A
  exact ⟨h1,by rw[←h1,←h2];ring,by rw[←h1,←h2,←h3];ring⟩

def quartic (p q r s x:ℝ):ℝ:=x^4-p*x^3+q*x^2-r*x+s
theorem quartic_moments {p q r s a b c d:ℝ} (hab:a<b) (hbc:b<c) (hcd:c<d)
    (A:quartic p q r s a=0) (B:quartic p q r s b=0)
    (C:quartic p q r s c=0) (D:quartic p q r s d=0):
    a+b+c+d=p ∧ a^2+b^2+c^2+d^2=p^2-2*q ∧ a^3+b^3+c^3+d^3=p^3-3*p*q+3*r ∧
      a^4+b^4+c^4+d^4=p^4-4*p^2*q+2*q^2+4*p*r-4*s :=by
  unfold quartic at A B C D
  let f₁ (x y:ℝ):=x^3+x^2*y+x*y^2+y^3-p*(x^2+x*y+y^2)+q*(x+y)-r
  let f₂ (x y z:ℝ):=x^2+y^2+z^2+x*y+x*z+y*z-p*(x+y+z)+q
  have div1 {x y:ℝ} (hx:x^4-p*x^3+q*x^2-r*x+s=0) (hy:y^4-p*y^3+q*y^2-r*y+s=0)
      (h:x<y):f₁ x y=0:=by
    have hm:(x-y)*f₁ x y=0:=by dsimp[f₁];linear_combination hx-hy
    exact (mul_eq_zero.mp hm).resolve_left (sub_ne_zero.mpr h.ne)
  have div2 {x y z:ℝ} (hx:f₁ x y=0) (hy:f₁ y z=0) (h:x<z): f₂ x y z=0:=by
    have hm:(x-z)*f₂ x y z=0:=by dsimp[f₁] at hx hy;dsimp[f₂];linear_combination hx-hy
    exact (mul_eq_zero.mp hm).resolve_left (sub_ne_zero.mpr h.ne)
  have ab:=div1 A B hab
  have bc:=div1 B C hbc
  have cd:=div1 C D hcd
  have ab2:=div2 ab bc (hab.trans hbc)
  have bc2:=div2 bc cd (hbc.trans hcd)
  dsimp[f₂] at ab2 bc2
  dsimp[f₁] at ab
  have h1:a+b+c+d=p:=by
    have hm:(a-d)*(a+b+c+d-p)=0:=by linear_combination ab2-bc2
    exact sub_eq_zero.mp ((mul_eq_zero.mp hm).resolve_left (sub_ne_zero.mpr ((hab.trans hbc).trans hcd).ne))
  have h2:a*b+a*c+a*d+b*c+b*d+c*d=q:=by rw[←h1] at ab2;linear_combination -ab2
  have h3:a*b*c+a*b*d+a*c*d+b*c*d=r:=by rw[←h1,←h2] at ab;linear_combination ab
  have h4:a*b*c*d=s:=by rw[←h1,←h2,←h3] at A;linear_combination -A
  exact ⟨h1,by rw[←h1,←h2];ring,by rw[←h1,←h2,←h3];ring,by rw[←h1,←h2,←h3,←h4];ring⟩
end
end SphericalDesigns.Polar
