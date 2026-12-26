import SphericalDesigns.Interval.LightGeometrySound
import SphericalDesigns.Interval.LightBData
import Mathlib.Analysis.Calculus.Deriv.MeanValue
namespace SphereCert.Geometry
open Real
theorem cubic_sine_any {x:ℝ} (hx:0≤x) : x-x^3/6≤Real.sin x := by
  let f:=fun x:ℝ=>Real.sin x-(x-x^3/6)
  have hder (z:ℝ):HasDerivAt f (Real.cos z-(1-3*z^2/6)) z := by
    convert (Real.hasDerivAt_sin z).sub ((hasDerivAt_id z).sub
      (((hasDerivAt_id z).pow 3).div_const 6)) using 1 <;> simp [f] <;> ring
  have hm:=monotone_of_hasDerivAt_nonneg hder (fun z=>by
    change (0:ℝ)≤Real.cos z-(1-3*z^2/6)
    linarith only[one_sub_sq_div_two_le_cos (x:=z)])
  have v:=hm hx
  change Real.sin 0-(0-0^3/6)≤Real.sin x-(x-x^3/6) at v
  norm_num at v
  linarith

theorem folded_sin {x θ:ℝ} (hx:0≤x) (hl:x≤θ) (hu:x≤π-θ):
    x-x^3/6≤Real.sin θ := by
  have xb:x≤π/2:=by linarith
  have xL:-(π/2)≤x:=by linarith [pi_pos]
  by_cases t:θ≤π/2
  · exact (cubic_sine_any hx).trans (monotoneOn_sin ⟨xL,xb⟩ ⟨xL.trans hl,t⟩ hl)
  · have up:π-θ≤π/2:=by linarith
    have k:=monotoneOn_sin ⟨xL,xb⟩ ⟨xL.trans hu,up⟩ hu
    rw[Real.sin_pi_sub] at k
    exact (cubic_sine_any hx).trans k
private theorem piclear (L x d:ℝ) (hd:0<d):
    ((78/25:ℝ)*L*(x/d-(x/d)^3/6))*(150*d^3)=468*L*d^2*x-78*L*x^3 :=by
  field_simp [hd.ne'] <;> ring
theorem longitude_q_lower {q:ℝ} (hq:13≤q): (39/25:ℝ)/q<Real.sin (π/(2*q)) := by
  have qp:0<q:=by linarith
  let x:ℝ:=157/(100*q)
  have xp:0<x:=by dsimp [x];positivity
  have xl:x≤1:=by dsimp [x];apply (div_le_one (by positivity)).2;linarith
  have theta:π/(2*q)≤π/2:=by
    apply (div_le_iff₀ (by positivity)).2
    nlinarith only [mul_nonneg pi_pos.le (show 0≤q-1 by linarith)]
  have t:x≤π/(2*q):=by
    dsimp [x];apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    nlinarith only[mul_nonneg (show 0≤π-3.14 by linarith [pi_gt_d2]) qp.le]
  have bound:=clip_sin_lower (θ:=π/(2*q)) xp xl t (by linarith)
  have qs:(169:ℝ)≤q^2:=by nlinarith only [mul_nonneg (show 0≤q-13 by linarith) (show 0≤q+13 by linarith)]
  have lower:(39/25:ℝ)/q <x-x^3/4:=by
    dsimp[x];field_simp [qp]
    nlinarith only[qs]
  exact lower.trans bound

theorem blueSite_sound {L q a:ℕ} (hL:0<L) (h:blueSite L q a=true) :
   0<(a:ℝ)/den ∧ (a:ℝ)/den<π ∧ 1<2*L*Real.sin (a/den:ℝ)*Real.sin (π/(2*q)) :=by
  let x:=folded a
  change decide (13≤q ∧ 0<x ∧ a<piCell ∧
    150*den^3*q+78*L*x^3<468*L*den^2*x)=true at h
  obtain ⟨qp,xp,ap,im⟩:=of_decide_eq_true h
  have xa:x≤a:=min_le_left _ _
  have xu:x≤piCell-a:=min_le_right _ _
  have ax:a+x≤piCell:=by omega
  have xr:(0:ℝ)<x:=by exact_mod_cast xp
  have qr:(13:ℝ)≤q:=by exact_mod_cast qp
  have xaR:(x:ℝ)≤a:=by exact_mod_cast xa
  have axR:(a:ℝ)+x≤piCell:=by exact_mod_cast ax
  have dd:(0:ℝ)<den:=by norm_num[den]
  have l0:(0:ℝ)<L:=by exact_mod_cast hL
  have hpos:0<(x:ℝ)/den:=div_pos xr dd
  have hleft:=div_le_div_of_nonneg_right xaR dd.le
  have hright:(x:ℝ)/den≤π-a/den:=by
    have z:=(div_le_div_of_nonneg_right axR dd.le).trans cellRatio_lt_pi.le
    rw[add_div] at z;linarith
  have hf:=folded_sin hpos.le hleft hright
  have dn:(0:ℝ)<150*(den:ℝ)^3:=by positivity
  have raw:(150:ℝ)*den^3*q+78*L*x^3<468*L*den^2*x:=by exact_mod_cast im
  have lb:(q:ℝ)<(78/25:ℝ)*L*((x:ℝ)/den-(x/den:ℝ)^3/6):=by
    apply (mul_lt_mul_iff_left₀ dn).mp;rw[piclear _ _ _ dd];linarith only[raw]
  have main:=lb.trans_le (mul_le_mul_of_nonneg_left hf (by positivity))
  have q0:(0:ℝ)<q:=by linarith
  have s0:0<Real.sin (a/den:ℝ):=Real.sin_pos_of_pos_of_lt_pi (hpos.trans_le hleft) (by linarith)
  have p:1<2*(L:ℝ)*Real.sin (a/den:ℝ)*((39/25:ℝ)/q):=by
    rw[←mul_div_assoc];apply (lt_div_iff₀ q0).2;linarith only[main]
  exact ⟨hpos.trans_le hleft,by linarith,p.trans (mul_lt_mul_of_pos_left (longitude_q_lower qr) (by positivity))⟩

theorem blueProperties {t:ℕ} {gs:List Ring} (h:blueGeometry t gs=true) :
  (gs.map (fun g=>g.q+g.r)).sum=(t+1)^2 ∧
  (∀g∈gs,blueSite (t+1) g.q g.a=true ∧
      (if g.r=0 then g.q%2==1 else g.r==g.q && decide (g.a≤g.b) && blueSite (t+1) g.r g.b)=true) ∧
  (∀p∈gs.zip gs.tail,pairGood (t+1) p=true) := by
  simpa only[blueGeometry,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,and_assoc] using h
theorem blueRings {t:ℕ} {gs:List Ring} (h:blueGeometry t gs=true) (g:Ring) (hg:g∈gs):
    1<2*(t+1:ℕ)*Real.sin (g.a/den:ℝ)*Real.sin (π/(2*g.q)) ∧
    (0<g.r → 1<2*(t+1:ℕ)*Real.sin (g.b/den:ℝ)*Real.sin (π/(2*g.r))) :=by
  have s:=(blueProperties h).2.1 _ hg
  refine ⟨(blueSite_sound (by omega) s.1).2.2,?_⟩
  intro hr
  have v:=s.2
  simp only [Nat.ne_of_gt hr,if_false,Bool.and_eq_true,and_assoc] at v
  exact (blueSite_sound (by omega) v.2.2).2.2
theorem blueGaps {t:ℕ} {gs:List Ring} (h:blueGeometry t gs=true) (p:Ring×Ring) (hp:p∈gs.zip gs.tail):
    (lastA p.1:ℝ)/den+1/((t+1:ℕ):ℝ)<(p.2.a:ℝ)/den :=
  integer_angle_gap (by omega) (of_decide_eq_true ((blueProperties h).2.2 p hp))
#print axioms blueSite_sound
#print axioms blueRings
end SphereCert.Geometry
