import SphericalDesigns.WindCells.CoeffBox
namespace SphericalDesigns.Mask.Sample
open SphereCert.Support
open Coefficients.Chart (s)
/-- Both samples may vary independently in the chart. Average first, then take
the signed difference; replacing it by absolute coefficients would be false. -/
def LK (F:Nat→ZBox)(X:ZBox)(filter chan swap:Bool)(i:Fin 4):ZBox:=
 let v:=Vbox F X filter chan (i.val%2==1)
 if (i.val≥2) != swap then scaleB (subB v v) 1 2 else v
noncomputable def LR (f g:Nat→ℝ)(x a b p q:ℝ)(filter chan swap:Bool)(i:Fin 4):ℝ:=
 let u:=Vtrue f x a p filter chan (i.val%2==1);let v:=Vtrue g x b q filter chan (i.val%2==1)
 if (i.val≥2) != swap then (u-v)/2 else (u+v)/2
lemma pair_ok {F:Nat→ZBox}{f g:Nat→ℝ}{X:ZBox}{x a b p q:ℝ}
 (hf:∀i<7,(F i).Holds s (f i))(hg:∀i<7,(F i).Holds s (g i))
 (hx:X.Holds s x)(ha:ratioB.Holds s a)(hb:ratioB.Holds s b)(hp:|p|≤1)(hq:|q|≤1)
 (filter chan swap:Bool)(i:Fin 4):
 (LK F X filter chan swap i).Holds s (LR f g x a b p q filter chan swap i):=by
 unfold LK LR
 split
 · exact differenceOk (Vok hf hx ha hp ..) (Vok hg hx hb hq ..)
 · exact averageOk (Vok hf hx ha hp ..) (Vok hg hx hb hq ..)
def partialBox(X:ZBox)(A:Bool→Fin 4→ZBox)(ch:Bool)(i j:Fin 4):ZBox:=
 prodB X (plusB (scaleB (prodB (A false i) (A false j)) (betaN ch) 1000)
                (scaleB (prodB (A true i) (A true j)) (etaN ch) 1000))
noncomputable def partialReal(x:ℝ)(A:Bool→Fin 4→ℝ)(ch:Bool)(i j:Fin 4):ℝ:=
 x*((A false i*A false j)*((betaN ch:ℝ)/1000)+(A true i*A true j)*((etaN ch:ℝ)/1000))
theorem partialOk {X:ZBox}{x:ℝ}{A:Bool→Fin 4→ZBox}{a:Bool→Fin 4→ℝ}(hx:X.Holds s x)
 (ok:∀w i,(A w i).Holds s (a w i))(ch:Bool)(i j:Fin 4):
 (partialBox X A ch i j).Holds s (partialReal x a ch i j):=by
 apply prodOk hx;apply plusB_sound
 · simpa only[Int.cast_ofNat] using scaleOk (prodOk (ok false i) (ok false j)) (betaN ch) 1000 (by decide)
 · simpa only[Int.cast_ofNat] using scaleOk (prodOk (ok true i) (ok true j)) (etaN ch) 1000 (by decide)
def scalarBox(F:Nat→ZBox)(i j:Fin 4):ZBox:=
 let z:=scaleB (prodB (F 2) (F 2)) 1 50
 if i=j then plusB z z else if i.val%2=j.val%2 then subB z z else zeroB
noncomputable def scalarReal(f g:Nat→ℝ)(i j:Fin 4):ℝ:=
 let a:=f 2*f 2/50;let b:=g 2*g 2/50
 if i=j then a+b else if i.val%2=j.val%2 then a-b else 0
lemma scalarOk{F:Nat→ZBox}{f g:Nat→ℝ}(hf:(F 2).Holds s (f 2))(hg:(F 2).Holds s (g 2))(i j:Fin 4):
 (scalarBox F i j).Holds s (scalarReal f g i j):=by
 have a:(scaleB (prodB (F 2) (F 2)) 1 50).Holds s (f 2*f 2/50):=by
  convert scaleOk (prodOk hf hf) 1 50 (by decide) using 1 <;>norm_num <;>ring
 have b:(scaleB (prodB (F 2) (F 2)) 1 50).Holds s (g 2*g 2/50):=by
  convert scaleOk (prodOk hg hg) 1 50 (by decide) using 1 <;>norm_num <;>ring
 unfold scalarBox scalarReal
 split
 · exact plusB_sound a b
 · split
   · exact subOk a b
   · exact zeroOk
def fourBox (f:Bool→Bool→ZBox) := plusB (plusB (f false false) (f false true)) (plusB (f true false) (f true true))
noncomputable def fourReal (f:Bool→Bool→ℝ) := (f false false+f false true)+(f true false+f true true)
theorem fourOk{F:Bool→Bool→ZBox}{f:Bool→Bool→ℝ}(h:∀a b,(F a b).Holds s (f a b)):
 (fourBox F).Holds s (fourReal f):=plusB_sound (plusB_sound (h ..) (h ..)) (plusB_sound (h ..) (h ..))
def Mbox (X:ZBox)(F:Nat→ZBox)(i j:Fin 4):ZBox:=
 plusB (fourBox (fun a b=>partialBox X (LK F X a b) b i j)) (scalarBox F i j)
noncomputable def Mreal (x a b p q:ℝ)(f g:Nat→ℝ)(i j:Fin 4):ℝ:=
 fourReal (fun k c=>partialReal x (LR f g x a b p q k c) c i j)+scalarReal f g i j
theorem signed_matrix_ok {F:Nat→ZBox}{f g:Nat→ℝ}{X:ZBox}{x a b p q:ℝ}
 (hf:∀i<7,(F i).Holds s (f i))(hg:∀i<7,(F i).Holds s (g i))
 (hx:X.Holds s x)(ha:ratioB.Holds s a)(hb:ratioB.Holds s b)(hp:|p|≤1)(hq:|q|≤1)(i j:Fin 4):
 (Mbox X F i j).Holds s (Mreal x a b p q f g i j):=by
 apply plusB_sound _ (scalarOk (hf 2 (by decide)) (hg 2 (by decide)) ..)
 apply fourOk;intro u v
 exact partialOk hx (pair_ok hf hg hx ha hb hp hq u v) v i j
#print axioms signed_matrix_ok
end SphericalDesigns.Mask.Sample
