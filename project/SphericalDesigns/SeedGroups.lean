import SphericalDesigns.Interval.LightGeometrySound
import SphericalDesigns.PhaseSeparation
import Mathlib.Data.List.Enum
namespace SphericalDesigns.Polar
open SphereCert.Geometry Real
noncomputable section
abbrev RingIndex (g:Ring):= Fin g.q ⊕ Fin g.r
abbrev SeedIndex (gs:List Ring):= (i:Fin gs.length) × RingIndex gs[i]
def seedAngle (g:Ring) (i:RingIndex g):ℝ:= match i with
  | .inl _=>(g.a:ℝ)/den
  | .inr _=>(g.b:ℝ)/den
def basePhase (g:Ring) (i c:ℕ):ℝ:=if c < i then π/(2*g.q) else 0
/-- The order/phase records of Appendix C. Latitude and longitude are not numerical
enclosures; coordinates are true points of the unit Euclidean sphere. -/
def seedPhase (g:Ring) (i c:ℕ)(p:RingIndex g):ℝ:=
  match p with
  | .inl k => basePhase g i c+2*π*(k:ℝ)/g.q
  | .inr k => if i=c then 2*π*(k:ℝ)/g.r
              else basePhase g i c+π/g.q+2*π*(k:ℝ)/g.r
def seedPoint (gs:List Ring)(p:SeedIndex gs):Sphere2:=
  latlon (seedAngle gs[p.1] p.2) (seedPhase gs[p.1] p.1 (gs.length/2) p.2)

lemma shape_at {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(i:Fin gs.length):
    13≤gs[i].q ∧ gs[i].q≤2*(t+1) ∧ gs[i].r≤2*(t+1) ∧
    (if i.val=0 ∨ i.val+1=gs.length then gs[i].q=13 ∧ gs[i].r=0
     else if i.val=gs.length/2 then t+1<gs[i].q ∧ t+1<gs[i].r ∧
         2*(t+1)*gs[i].a+den<2*(t+1)*gs[i].b
     else 15≤gs[i].q ∧ gs[i].r=gs[i].q ∧ gs[i].a≤gs[i].b):=by
  have s:=(verified_properties h).2.2.1 (gs[i],i.val) (List.mk_mem_zipIdx_iff_getElem?.2 (by simp))
  exact of_decide_eq_true s

lemma ring_sorted {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(i:Fin gs.length):
    gs[i].r=0 ∨ (gs[i].a≤gs[i].b ∧ (i.val=gs.length/2 ∨ gs[i].r=gs[i].q)):=by
  have s:=(shape_at h i).2.2.2
  split_ifs at s with p c
  · exact .inl s.2
  · exact .inr ⟨by
      by_contra! w
      have:=Nat.mul_le_mul_left (2*(t+1)) w.le
      omega, .inl c⟩
  · exact .inr ⟨s.2.2,.inr s.2.1⟩

lemma bounds_between {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(i:Fin gs.length)(p:RingIndex gs[i]):
    (gs[i].a:ℝ)/den≤seedAngle gs[i] p ∧ seedAngle gs[i] p≤(lastA gs[i]:ℝ)/den:=by
  have w:=ring_sorted h i
  have positive:(0:ℝ)≤den:=by positivity
  cases p with
  | inl u =>
    refine ⟨le_rfl,?_⟩
    rcases w with w|w
    · change (gs[i].a:ℝ)/den≤(lastA gs[i]:ℝ)/den
      rw[lastA,if_pos w]
    · unfold seedAngle lastA
      split_ifs <;> first | rfl | exact div_le_div_of_nonneg_right (by exact_mod_cast w.1) positive
  | inr u =>
    have n:gs[i].r≠0:=by have:=u.isLt;omega
    have a:gs[i].a≤gs[i].b:=(w.resolve_left n).1
    exact ⟨div_le_div_of_nonneg_right (by exact_mod_cast a) positive, by change (gs[i].b:ℝ)/den≤(lastA gs[i]:ℝ)/den;rw[lastA,if_neg n]⟩

lemma adjacent_source {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true)(u:ℕ)(hu:u+1<gs.length):
    (lastA gs[u]:ℝ)/den+1/((t+1:ℕ):ℝ)<(gs[u+1].a:ℝ)/den:=by
  apply real_group_gaps h (gs[u],gs[u+1])
  have l:u<(gs.zip gs.tail).length:=by simp;omega
  have g:=List.getElem_mem (l:=gs.zip gs.tail) (n:=u) l
  simpa [List.getElem_zip,List.getElem_tail] using g

private lemma finite_chain {n:ℕ}(a:Fin n→ℝ)(s:∀i j:Fin n,j.val=i.val+1→a i≤a j):Monotone a:=by
  cases n with
  | zero=>intro i;exact Fin.elim0 i
  | succ n=>exact Fin.monotone_iff_le_succ.mpr fun i=>s _ _ rfl

lemma before_group {t:ℕ}{gs:List Ring}(h:verifyGeometry t gs=true){i j:Fin gs.length}(lt:i<j):
    (lastA gs[i]:ℝ)/den+1/((t+1:ℕ):ℝ)<(gs[j].a:ℝ)/den:=by
  let a (k:Fin gs.length):ℝ:=(gs[k].a:ℝ)/den
  have step (u:ℕ)(hu:u+1<gs.length):(gs[u].a:ℝ)/den<(gs[u+1].a:ℝ)/den:=by
    let x:Fin gs.length:=⟨u,by omega⟩
    have q:= (shape_at h x).1
    have lo:=bounds_between h x (.inl ⟨0,by omega⟩)
    have sep:=adjacent_source h u hu
    have ad:(gs[u].a:ℝ)/den≤(lastA gs[u]:ℝ)/den:=lo.2
    have pp:0<(1:ℝ)/((t+1:ℕ):ℝ):=by positivity
    linarith
  have mono:Monotone a:=by
    apply finite_chain;intro x y eq
    have tt:=step x (by have yy:=y.isLt;omega)
    change _≤(gs[y.val].a:ℝ)/den
    simp only [eq]
    exact tt.le
  let next:Fin gs.length:=⟨i.val+1,by have:=j.isLt;omega⟩
  exact (adjacent_source h i.val next.isLt).trans_le (mono (show next≤j by change i.val+1≤j.val;omega))
end
end SphericalDesigns.Polar
