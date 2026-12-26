import SphericalDesigns.LatitudeNonlinearEvaluable
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 131072
local instance : Inhabited ZBox := ⟨⟨0,0⟩⟩
local instance : Inhabited Box := ⟨zeroBox⟩
structure TraceTable where
 a:Array ZBox
 e:Array Box
 t:Array Box
def TR (v:TraceTable)(j:ℕ):(ZBox×ZBox×ZBox)×(Box×Box):=((v.a[j]!,v.a[j+1]!,v.a[j+2]!),(v.e[j]!,v.t[j]!))
def startTR(k:ℤ)(u:ℚ):(ZBox×ZBox×ZBox)×(Box×Box):=
 let b:=seed300 k u;let w:=reciprocal Q300 (argBox k u)
 (initA Q300 w b.1 b.2,Numeric.run Q300 w (phase300 u) 0)
def nxtTR(si:ZBox)(j:ℕ)(v:(ZBox×ZBox×ZBox)×(Box×Box)): (ZBox×ZBox×ZBox)×(Box×Box):=
 (advanceA Q300 si j v.1,advanceT Q300 si j v.2)
def initPass(z:TraceTable)(k:ℤ)(u:ℚ):Bool:=decide (TR z 0=startTR k u)
def transPass(z:TraceTable)(s:ZBox)(j:ℕ):Bool:=decide (TR z (j+1)=nxtTR s j (TR z j))
theorem traceSound(z:TraceTable)(k:ℤ)(u:ℚ)(w:ZBox)(he:w=reciprocal Q300 (argBox k u))(j:ℕ)
 (fi:initPass z k u=true)(fe:∀l<j,transPass z w l=true):
 TR z j=(rows k u j).2:=by
 induction j with
 |zero=>exact of_decide_eq_true fi
 |succ j ih=>
  rw[show TR z (j+1)=nxtTR w j (TR z j) from of_decide_eq_true (fe j (by omega))]
  rw[ih (fun l hl=>fe l (by omega)),he];rfl
theorem trace_true(z:TraceTable)(k:ℤ)(u:ℚ)(w:ZBox)(he:w=reciprocal Q300 (argBox k u))(j:ℕ)
 (fi:initPass z k u=true)(fe:∀l<j,transPass z w l=true)(hk:|k|≤125)(hu:|u|≤2)(sep:strict (argBox k u)):
 z.a[j]!.Holds Q300 (br j (ν k u)) ∧ Holds Q300 z.t[j]! (intervalCoeff (ν k u) j):=by
 have e:=traceSound z k u w he j fi fe;have s:=rows_eq k u j
 have a:=congrArg (fun p:(ZBox×ZBox×ZBox)×(Box×Box)=>p.1.1) e
 have t:=congrArg (fun p:(ZBox×ZBox×ZBox)×(Box×Box)=>p.2.2) e
 change z.a[j]! = (rows k u j).2.1.1 at a
 change z.t[j]! = (rows k u j).2.2.2 at t
 rw[a,t,congrArg Prod.fst s.1,congrArg Prod.snd s.2]
 exact ⟨beta_slot k u j hk hu sep,interval_slot k u j hu sep⟩
def traceC(z:TraceTable)(j:ℕ):Box:=fastCauchy ⟨z.a,z.t⟩ j
lemma sumTo{q:ℕ}{f:ℕ→Box}{w:ℕ→ℂ}{n:ℕ}(h:∀j<n,Holds q (f j) (w j)):
 Holds q (sumBox f n) (∑j∈range n,w j):=by
 induction n with
 |zero=>simpa only[sumBox,range_zero,sum_empty] using zeroBox_ok q
 |succ n ih=>rw[sumBox,sum_range_succ];exact hadd (ih (fun j hj=>h j (by omega))) (h n (by omega))
theorem traceC_true(z:TraceTable)(k:ℤ)(u:ℚ)(w:ZBox)(he:w=reciprocal Q300 (argBox k u))(j:ℕ)
 (fi:initPass z k u=true)(fe:∀l<j,transPass z w l=true)(hk:|k|≤125)(hu:|u|≤2)(sep:strict (argBox k u)):
 Holds Q300 (traceC z j) (conv (intervalCoeff (ν k u)) (betaSeries (ν k u)) j):=by
 apply sumTo;intro l hl
 rw[breal,mul_comm]
 exact Numeric.hscale (by decide:0<Q300)
  (trace_true z k u w he (j-l) fi (fun h hr=>fe h (by omega)) hk hu sep).1
  (trace_true z k u w he l fi (fun h hr=>fe h (by omega)) hk hu sep).2
#print axioms traceC_true
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
