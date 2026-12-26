import SphericalDesigns.WindCells.Chart
open SphereCert.Support
namespace SphericalDesigns.Mask.Sample
open Coefficients.Chart (s)
lemma scale_pos:0<s:=by decide
abbrev prodB(a b:ZBox):ZBox:=mulOut s a b
abbrev constB(n d:ℤ):ZBox:=put s d n
abbrev subB(a b:ZBox):ZBox:=plusB a (negB b)
abbrev scaleB(a:ZBox)(n d:ℤ):ZBox:=prodB a (constB n d)
abbrev zeroB:ZBox:=⟨0,0⟩
abbrev unitB:ZBox:=⟨-s,s⟩
lemma subOk{A B:ZBox}{a b:ℝ}(ha:A.Holds s a)(hb:B.Holds s b):
 (subB A B).Holds s (a-b):=by simpa only[sub_eq_add_neg] using plusB_sound ha (negB_sound hb)
lemma prodOk{A B:ZBox}{a b:ℝ}(ha:A.Holds s a)(hb:B.Holds s b):
 (prodB A B).Holds s (a*b):=mulOut_sound scale_pos ha hb
lemma scaleOk{A:ZBox}{a:ℝ}(ha:A.Holds s a)(n d:ℤ)(dp:0<d):
 (scaleB A n d).Holds s (a*((n:ℝ)/d)):=prodOk ha (put_ok dp _)
lemma zeroOk:zeroB.Holds s 0:=by simp[ZBox.Holds,zeroB]
lemma unitOk{p:ℝ}(h:|p|≤1):unitB.Holds s p:=by
 have sp:0≤(s:ℝ):=by exact_mod_cast scale_pos.le
 obtain ⟨l,r⟩:=abs_le.mp h
 have h1:=mul_le_mul_of_nonneg_left l sp
 have h2:=mul_le_mul_of_nonneg_left r sp
 simpa only[unitB,ZBox.Holds,Int.cast_neg,mul_neg,mul_one] using And.intro h1 h2
lemma averageOk{V:ZBox}{a b:ℝ}(ha:V.Holds s a)(hb:V.Holds s b):
 V.Holds s ((a+b)/2):=by
 obtain ⟨l,h⟩:=ha;obtain ⟨p,q⟩:=hb;constructor <;>linarith
lemma differenceOk{V:ZBox}{a b:ℝ}(ha:V.Holds s a)(hb:V.Holds s b):
 (scaleB (subB V V) 1 2).Holds s ((a-b)/2):=by
 convert scaleOk (subOk ha hb) 1 2 (by decide) using 1 <;> push_cast <;>ring
def ratioB:ZBox:=⟨(constB 9976 10000).lo,(constB 10024 10000).hi⟩
lemma ratioOk{a:ℝ}(lo:9976/10000≤a)(hi:a≤10024/10000):ratioB.Holds s a:=by
 have sp:0≤(s:ℝ):=by exact_mod_cast scale_pos.le
 have l:= (put_ok (s:=s) (den:=10000) (by decide) 9976).1
 have r:= (put_ok (s:=s) (den:=10000) (by decide) 10024).2
 norm_num only[Int.cast_ofNat] at l r lo hi
 exact ⟨l.trans (mul_le_mul_of_nonneg_left lo sp),(mul_le_mul_of_nonneg_left hi sp).trans r⟩
def betaN(k:Bool):ℤ:=if k then 79 else 154
def etaN(k:Bool):ℤ:=if k then -94 else -201
def rN(j:Bool):ℤ:=if j then 118 else 29
def off(j:Bool)(n:Nat):Nat:=if j then n+1 else n
def ratB(X:ZBox):ZBox:=prodB ratioB (scaleB X 1 310)
def Vbox(F:Nat→ZBox)(X:ZBox)(j k second:Bool):ZBox:=
 if k then (if second then scaleB (F (off j 3)) (rN j) 100 else zeroB) else
 if second then prodB unitB (prodB (ratB X) (F (off j 5))) else F (off j 0)
noncomputable def Vtrue(f:Nat→ℝ)(x a p:ℝ)(j k second:Bool):ℝ:=
 if k then (if second then f (off j 3)*((rN j:ℝ)/100) else 0) else
 if second then p*(a*(x/310)*f (off j 5)) else f (off j 0)
lemma Vok{F:Nat→ZBox}{f:Nat→ℝ}{X:ZBox}{x a p:ℝ}(hf:∀i<7,(F i).Holds s (f i))
 (hx:X.Holds s x)(ha:ratioB.Holds s a)(hp:|p|≤1)(j k second:Bool):
 (Vbox F X j k second).Holds s (Vtrue f x a p j k second):=by
 have hs: (scaleB X 1 310).Holds s (x/310):=by
  convert scaleOk hx 1 310 (by decide) using 1 <;>norm_num <;>ring
 have r: (ratB X).Holds s (a*(x/310)):=prodOk ha hs
 cases k <;>cases second
 · exact hf _ (by cases j<;>decide)
 · exact prodOk (unitOk hp) (prodOk r (hf _ (by cases j<;>decide)))
 · exact zeroOk
 · simpa only[Int.cast_ofNat] using scaleOk (hf (off j 3) (by cases j<;>decide)) (rN j) 100 (by decide)
#print axioms Vok
end SphericalDesigns.Mask.Sample
