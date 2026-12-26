import SphericalDesigns.Interval.LightGeometryData
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic
namespace SphereCert.Geometry
open Real

theorem clip_sin_lower {θ w:ℝ} (hw:0<w) (h1:w≤1) (hl:w≤θ) (hu:w≤π-θ):
    w-w^3/4<Real.sin θ := by
  have pp : 1≤π/2 := by linarith [pi_gt_three]
  have lb : -(π/2)≤w := by linarith
  have h:=Real.sin_gt_sub_cube hw h1
  by_cases t:θ≤π/2
  · exact h.trans_le (monotoneOn_sin ⟨lb,h1.trans pp⟩ ⟨lb.trans hl,t⟩ hl)
  · have up:π-θ≤π/2:=by linarith
    have k:=monotoneOn_sin ⟨lb,h1.trans pp⟩ ⟨lb.trans hu,up⟩ hu
    rw[Real.sin_pi_sub] at k
    exact h.trans_le k

private theorem clear_cubic (a x d:ℝ) (hd:0<d):
    (a*(x/d-(x/d)^3/4))*(4*d^3)=4*a*d^2*x-a*x^3 := by
  field_simp [hd.ne'] <;> ring

theorem cellRatio_lt_pi : (piCell:ℝ)/den<π := by
  have h:(piCell:ℝ)/den≤3.14159 :=by norm_num[piCell,den]
  linarith [pi_gt_d6]
/-- Integer acceptance implies all four strict real inequalities at this actual latitude.
Only clipping, integer powers and comparisons are used by the checker. -/
theorem siteGood_sound {L q a:ℕ} (hL:0<L) (h:siteGood L q a=true) :
  0<(a:ℝ)/den ∧ (a:ℝ)/den<π ∧
  3<(L:ℝ)*Real.sin (a/den:ℝ) ∧ (q:ℝ)<4*L*Real.sin (a/den:ℝ) := by
  let x:=clipped a
  change decide (0<x ∧ a<piCell ∧ 12*den^3+L*x^3<4*L*den^2*x ∧
    4*den^3*q+4*L*x^3<16*L*den^2*x)=true at h
  obtain ⟨xp,ap,b₁,b₂⟩:=of_decide_eq_true h
  have xd : x≤den :=min_le_left _ _
  have xa : x≤a :=(min_le_right _ _).trans (min_le_left _ _)
  have xw : x≤piCell-a :=(min_le_right _ _).trans (min_le_right _ _)
  have ax : a+x≤piCell :=by omega
  have xr:(0:ℝ)<x :=by exact_mod_cast xp
  have xdr:(x:ℝ)≤den :=by exact_mod_cast xd
  have xar:(x:ℝ)≤a :=by exact_mod_cast xa
  have axr:(a:ℝ)+x≤piCell :=by exact_mod_cast ax
  have dd:(0:ℝ)<den:=by norm_num[den]
  have l0:(0:ℝ)<L:=by exact_mod_cast hL
  have hpos:0<(x:ℝ)/den:=div_pos xr dd
  have hleft:=div_le_div_of_nonneg_right xar dd.le
  have hright:(x:ℝ)/den≤π-a/den:=by
    have z:=(div_le_div_of_nonneg_right axr dd.le).trans cellRatio_lt_pi.le
    rw[add_div] at z
    linarith
  have hlow:=clip_sin_lower (θ:=(a:ℝ)/den) hpos ((div_le_one dd).2 xdr) hleft hright
  have hb1:(12:ℝ)*den^3+L*x^3<4*L*den^2*x:=by exact_mod_cast b₁
  have hb2:(4:ℝ)*den^3*q+4*L*x^3<16*L*den^2*x:=by exact_mod_cast b₂
  have d3:(0:ℝ)<4*(den:ℝ)^3:=by positivity
  have v:3<(L:ℝ)*((x:ℝ)/den-(x/den:ℝ)^3/4):=by
    apply (mul_lt_mul_iff_left₀ d3).mp
    rw[clear_cubic _ _ _ dd]
    linarith only[hb1]
  have w:(q:ℝ)<(4*(L:ℝ))*((x:ℝ)/den-(x/den:ℝ)^3/4):=by
    apply (mul_lt_mul_iff_left₀ d3).mp
    rw[clear_cubic _ _ _ dd]
    linarith only[hb2]
  exact ⟨hpos.trans_le hleft,by linarith,
    v.trans (mul_lt_mul_of_pos_left hlow l0),w.trans (mul_lt_mul_of_pos_left hlow (by positivity))⟩

theorem verified_properties {t:ℕ} {gs:List Ring} (h:verifyGeometry t gs=true) :
    (3≤gs.length ∧ gs.length<t+1 ∧ (gs.map (fun g=>g.q+g.r)).sum=(t+1)^2) ∧
    (∀g∈gs,siteGood (t+1) g.q g.a=true ∧ (g.r=0 ∨ siteGood (t+1) g.r g.b=true)) ∧
    (∀p∈gs.zipIdx,shapeGood (t+1) gs.length p.2 p.1=true) ∧
    (∀p∈gs.zip gs.tail,pairGood (t+1) p=true) := by
  simpa [verifyGeometry,Bool.and_eq_true,List.all_eq_true,Bool.or_eq_true, and_assoc] using h

theorem real_sites {t:ℕ} {gs:List Ring} (h:verifyGeometry t gs=true)
    (g:Ring) (hm:g∈gs) :
    3<((t+1:ℕ):ℝ)*Real.sin (g.a/den:ℝ) ∧ (g.q:ℝ)<4*(t+1:ℕ)*Real.sin (g.a/den:ℝ) ∧
    (0<g.r → 3<((t+1:ℕ):ℝ)*Real.sin (g.b/den:ℝ) ∧ (g.r:ℝ)<4*(t+1:ℕ)*Real.sin (g.b/den:ℝ)) := by
  have s:=(verified_properties h).2.1 g hm
  have z:=(siteGood_sound (by omega) s.1).2.2
  refine ⟨z.1,z.2,?_⟩
  intro hr
  exact (siteGood_sound (by omega) (s.2.resolve_left (by omega))).2.2

theorem integer_angle_gap {x y L:ℕ} (hl:0<L) (h:x*L+den<y*L) :
    (x:ℝ)/den+1/(L:ℝ)<(y:ℝ)/den := by
  have hv:(x:ℝ)*L+den<(y:ℝ)*L:=by exact_mod_cast h
  have hd:(0:ℝ)<den:=by norm_num[den]
  have hp:(0:ℝ)<L:=by exact_mod_cast hl
  field_simp [hd,hp]
  linarith

theorem real_group_gaps {t:ℕ} {gs:List Ring} (h:verifyGeometry t gs=true)
    (p:Ring×Ring) (hp:p∈gs.zip gs.tail) :
    (lastA p.1:ℝ)/den+1/((t+1:ℕ):ℝ)<(p.2.a:ℝ)/den := by
  have z:pairGood (t+1) p=true:=(verified_properties h).2.2.2 p hp
  exact integer_angle_gap (by omega) (of_decide_eq_true z)

theorem real_central_gap {t:ℕ} {gs:List Ring} (h:verifyGeometry t gs=true) (g:Ring)
    (hg:(g,gs.length/2)∈gs.zipIdx) :
    (g.a:ℝ)/den+1/((2*(t+1):ℕ):ℝ)<(g.b:ℝ)/den := by
  have nn:=(verified_properties h).1.1
  have hh:=(verified_properties h).2.2.1 (g,gs.length/2) hg
  have q:=of_decide_eq_true hh
  have n0: ¬(gs.length/2=0 ∨ gs.length/2+1=gs.length):=by omega
  have z:2*(t+1)*g.a+den<2*(t+1)*g.b:= by
    have v := q.2.2.2
    change (if gs.length/2=0 ∨ gs.length/2+1=gs.length then _
      else if gs.length/2=gs.length/2 then _ else _) at v
    simp only [n0,if_false,if_true] at v
    exact v.2.2
  apply integer_angle_gap (by positivity)
  simpa only [Nat.mul_comm g.a,Nat.mul_comm g.b] using z

#print axioms real_central_gap
#print axioms siteGood_sound
#print axioms verified_properties
#print axioms real_sites
end SphereCert.Geometry
