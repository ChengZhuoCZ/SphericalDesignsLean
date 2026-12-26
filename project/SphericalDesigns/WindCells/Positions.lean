import SphericalDesigns.WindCells.CoeffBox
namespace SphericalDesigns.Mask.Sample
open SphereCert.Support
open Coefficients.Chart (s)
def net:ℤ:=8000
def interval(A B d:ℤ):ZBox:=⟨(constB A d).lo,(constB B d).hi⟩
theorem interval_ok{A B d:ℤ}(dp:0<d){x:ℝ}(lo:(A:ℝ)/d≤x)(hi:x≤(B:ℝ)/d):
 (interval A B d).Holds s x:=by
 have sp:0≤(s:ℝ):=by exact_mod_cast scale_pos.le
 exact ⟨(put_ok (s:=s) dp A).1.trans (mul_le_mul_of_nonneg_left lo sp),
    (mul_le_mul_of_nonneg_left hi sp).trans (put_ok (s:=s) dp B).2⟩
def frac(a l r:ℤ):ZBox:=interval ((100*l-a*net)*(310*net)-61*r^2)
 ((100*r-a*net)*(310*net)+61*r^2) (310*net^2)
lemma position_chart {a l r:ℤ}{x y:ℝ}(xp:0≤x)(l0:(l:ℝ)/net≤x)(r0:x≤(r:ℝ)/net)
 (err:|y-x|≤61/100*x^2/310): (frac a l r).Holds s (100*y-a):=by
 have v:0≤(r:ℝ)/net:=xp.trans r0
 have h2:=sq_le_sq₀ xp v |>.2 r0
 have n0:(net:ℝ)=8000:=rfl
 rw[n0] at l0 r0 h2 v
 obtain ⟨eu,ev⟩:=abs_le.mp err
 apply interval_ok (by decide)
 · push_cast;rw[n0];linarith only[l0,eu,h2]
 · push_cast;rw[n0];linarith only[r0,ev,h2]
theorem radius_of_bounds(Z:ZBox){u:ℝ}(inZ:Z.Holds s u)
 (lb: -129*s≤100*Z.lo)(ub:100*Z.hi≤129*s): |u|≤129/100:=by
 have s0:0<(s:ℝ):=by exact_mod_cast scale_pos
 have h: -(129:ℝ)*s≤100*Z.lo:=by exact_mod_cast lb
 have h':100*(Z.hi:ℝ)≤129*s:=by exact_mod_cast ub
 rcases inZ with ⟨a,b⟩
 apply abs_le.mpr;constructor
 · apply (mul_le_mul_iff_right₀ s0).mp;nlinarith only[h,a]
 · apply (mul_le_mul_iff_right₀ s0).mp;nlinarith only[h',b]
theorem physical_cell (a l r:ℤ)(b:Nat→List ZBox)
 (ok:∀g<7,Coefficients.Chart.checked a g (b g)=true)
 (lo: -129*s≤100*(frac a l r).lo)(hi:100*(frac a l r).hi≤129*s)
 {x y:ℝ}(xp:0≤x)(low:(l:ℝ)/net≤x)(high:x≤(r:ℝ)/net)(dist:|y-x|≤61/100*x^2/310)
 (g:Nat)(g7:g<7):
 (pad (hornerBox s (frac a l r) (b g)) Coefficients.Chart.allowance).Holds s
 (eval y (Coefficients.Chart.field g)/Coefficients.den):=by
 let pos:=position_chart (a:=a) xp low high dist
 let z:=Coefficients.Chart.chart_sound (b g) g7 (ok g g7) pos (radius_of_bounds _ pos lo hi)
 rwa[show ((a:ℝ)+(100*y-a))/100=y by ring] at z
#print axioms physical_cell
end SphericalDesigns.Mask.Sample
