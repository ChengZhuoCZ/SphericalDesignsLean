import SphericalDesigns.Interval.FastBoxes
import Mathlib.Analysis.Complex.Exponential
namespace SphericalDesigns.Wind
open Real SphereCert.Support Finset
set_option maxRecDepth 32768
set_option maxHeartbeats 400000
abbrev Q : ℕ := 1000000000
def pt(a:ℤ):ZBox:=⟨a,a⟩
def coeff (i j:Bool)(der:Bool):ℤ:=
 if i then (if j then (if der then -9531 else -104368) else (if der then -3652 else 75996))
 else (if j then (if der then -19579 else -223444) else (if der then -6822 else 147241))
def cbox(i j d:Bool):ZBox:=pt (1000*coeff i j d)
def add:=plusB
def sub(a b:ZBox):ZBox:=add a (negB b)
def prod:=mulOut Q
structure Phase where
 arg:ZBox
 si:ZBox
 co:ZBox
deriving Repr
def phase(a:ZBox):Phase:=
 let z:=trigScan Q (divPos a 2) 25
 ⟨a,padOne z.2.1,padOne z.2.2⟩
def minusP(x:Phase):Phase:=⟨negB x.arg,negB x.si,x.co⟩
def unitTerm (i:Bool)(j:Bool)(w t:ZBox):ZBox:=prod (add (cbox i j false) (prod w (cbox i j true))) t
def term(i:Bool)(u v:Phase):ZBox:=
 let w:=prod u.arg v.arg
 add (unitTerm i false w (prod u.co v.co)) (unitTerm i true w (prod u.si v.si))
def mat (u v:Phase)(R:ZBox):ZBox:=add (prod (prod u.arg v.arg) (term false u v)) (prod R (term true u v))
def diag (u:Phase)(R:ZBox):ZBox:=sub (mat u u R) (prod (pt 5672000) (add (prod u.arg u.arg) R))
def radius(r:Bool):ZBox:=pt (if r then 1392400000 else 84100000)
noncomputable def valRadius(r:Bool):ℝ:=if r then 118/100 else 29/100
def Ph (A:Phase)(w:ℝ):Prop:=A.arg.Holds Q w ∧ A.si.Holds Q (sin (w/2)) ∧ A.co.Holds Q (cos (w/2))
theorem trig_zero (c:ℕ→ℤ)(n:ℕ):polyReal c n 0=(c 0:ℝ):=by
 unfold polyReal;rw[sum_eq_single 0];all_goals simp_all
theorem phase_valid{U:ZBox}{w:ℝ}(h:U.Holds Q w)(non:0≤w)(le:w≤2):Ph (phase U) w:=by
 have hh: (divPos U 2).Holds Q (w/2):=by exact_mod_cast divPos_sound (d:=(2:ℤ)) (by decide) h
 have z:(padOne (polyBox Q (divPos U 2) (fun k=>(trigSigns k).1) 25)).Holds Q (sin (w/2)) ∧
         (padOne (polyBox Q (divPos U 2) (fun k=>(trigSigns k).2) 25)).Holds Q (cos (w/2)):=by
  rcases eq_or_lt_of_le non with eq|pos
  · subst w
    have one (b:Bool):=polyBox_sound (by decide:0<(Q:ℤ)) hh (fun k=>if b then (trigSigns k).1 else (trigSigns k).2) 25
    constructor
    · apply padOne_sound (by decide) (by simpa using one true)
      simp[trig_zero,trigSigns]
    · apply padOne_sound (by decide) (by simpa using one false)
      simp[trig_zero,trigSigns]
  · exact verifiedTrig (by decide) hh (by positivity) (by linarith) (by decide +kernel)
 exact ⟨h,by simpa only[phase,trigScan_eq] using z.1,by simpa only[phase,trigScan_eq] using z.2⟩
theorem minus_valid {U:Phase}{u:ℝ}(h:Ph U u):Ph (minusP U) (-u):=by
 rcases h with ⟨a,b,c⟩
 exact ⟨negB_sound a,by simpa only[neg_div,Real.sin_neg] using negB_sound b,by simpa only[neg_div,Real.cos_neg] using c⟩
noncomputable def realCoeff(i j d:Bool):ℝ:=(coeff i j d:ℝ)/1000000
noncomputable def component(i:Bool)(u v:ℝ):ℝ:=
 (realCoeff i false false+u*v*realCoeff i false true)*cos (u/2)*cos (v/2)+
 (realCoeff i true false+u*v*realCoeff i true true)*sin (u/2)*sin (v/2)
noncomputable def entry(u v t:ℝ):ℝ:=u*v*component false u v+t^2*component true u v
noncomputable def diagR(u t:ℝ):ℝ:=entry u u t-(5672/1000000)*(u^2+t^2)
lemma cf_holds(i j b:Bool):(cbox i j b).Holds Q (realCoeff i j b):=by
 simp only[cbox,pt,ZBox.Holds,realCoeff];push_cast;constructor <;>ring_nf <;>norm_num
lemma rad_holds(b:Bool):(radius b).Holds Q ((valRadius b)^2):=by cases b <;>norm_num[radius,valRadius,pt,ZBox.Holds]
lemma mul_ok{A B:ZBox}{x y:ℝ}(a:A.Holds Q x)(b:B.Holds Q y):(prod A B).Holds Q (x*y):=mulOut_sound (by decide) a b
lemma sub_ok{A B:ZBox}{x y:ℝ}(a:A.Holds Q x)(b:B.Holds Q y):(sub A B).Holds Q (x-y):=by simpa only[sub_eq_add_neg] using plusB_sound a (negB_sound b)
lemma term_ok{U V:Phase}{u v:ℝ}(a:Ph U u)(b:Ph V v)(i:Bool):
 (term i U V).Holds Q (component i u v):=by
 let w:=mul_ok a.1 b.1
 have z(j:Bool)(B:ZBox)(s:ℝ)(hb:B.Holds Q s):=(mul_ok (plusB_sound (cf_holds i j false) (mul_ok w (cf_holds i j true))) hb)
 simpa only[component,mul_assoc] using plusB_sound (z false _ _ (mul_ok a.2.2 b.2.2)) (z true _ _ (mul_ok a.2.1 b.2.1))
lemma mat_ok{U V:Phase}{u v:ℝ}(a:Ph U u)(b:Ph V v)(r:Bool):
 (mat U V (radius r)).Holds Q (entry u v (valRadius r)):=plusB_sound (mul_ok (mul_ok a.1 b.1) (term_ok a b false)) (mul_ok (rad_holds r) (term_ok a b true))
lemma diag_ok{U:Phase}{u:ℝ}(a:Ph U u)(r:Bool):(diag U (radius r)).Holds Q (diagR u (valRadius r)):=by
 have tau:(pt 5672000).Holds Q ((5672/1000000):ℝ):=by norm_num[ZBox.Holds,pt]
 simpa only[diagR,pow_two] using sub_ok (mat_ok a a r) (mul_ok tau (plusB_sound (mul_ok a.1 a.1) (rad_holds r)))
#print axioms mat_ok
#print axioms diag_ok
end SphericalDesigns.Wind
