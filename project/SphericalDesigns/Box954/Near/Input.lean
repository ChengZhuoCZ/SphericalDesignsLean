import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
namespace NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def nearOKwith(r:Nat)(y:Low)(side:Bool):Bool:=
 let c:=if r<58 then 0 else 1
 let d:=r%58
 let u:=muls[r]!
 let mu:Rat:=(u:Rat)/mux
 let wn:Rat:=(wnum[r]!:Rat)/dex
 let cc:Rat:=(income c d u:Rat)/(ss*mux)
 let p:=ep*(1+absR mu+wn+cc)+((1+absR mu)*42/10^8+wn*421/10^9+70/10^12)*(295/100)*ext
 let fac:=absR (wes c d-mu*wes 1 0)+absR (wes c (503-d)-mu*wes 1 503)+(2+2*absR mu)*ea
 let E:=p+(y.mot:Rat)/(mux*dex*dex*srcs)+(1+absR mu)*eB+fac*amp
 let b:Rat:=(if side && c==0 then -1 else 1)*bas c (if side then 503-d else d)-mu*bas 1 (if side then 503 else 0)
 let lo:=b+(y.lo:Rat)/(mux*dex*dex*srcs)+min (mu*targetLo) (mu*targetHi)-E
 let hi:=b+(y.hi:Rat)/(mux*dex*dex*srcs)+max (mu*targetLo) (mu*targetHi)+E
 let w:=rangeB c d
 decide (wn≤60 ∧ ((r=58 ∧ w.1=0 ∧ w.2=0) ∨ (w.1<lo ∧ hi<w.2)))
theorem near_ok_separate(r:Nat)(zz:Array Nat)(s:Bool):
 nearOK r zz s=nearOKwith r (closeLow (if r<58 then 0 else 1) (r%58) muls[r]! zz s) s:=rfl
def fromLow(v:Low):Int×Int×Int:=(v.lo,v.hi,v.mot)
theorem fromLow_injective {a b:Low}(w:fromLow a=fromLow b):a=b:=by
 cases a;cases b;simpa [fromLow] using w
def lowAt(v:Array (Int×Int×Int))(j:Nat):Low:=let u:=v[j]!;⟨u.1,u.2.1,u.2.2⟩
def part(r:Nat)(zz:Array Nat)(s:Bool)(j:Nat)(v:Array (Int×Int×Int)):Bool :=
 decide (fromLow (blend (lowAt v j) (nearCell (if r<58 then 0 else 1) (r%58) muls[r]! zz s j))=fromLow (lowAt v (j+1)))
theorem complete(r:Nat)(zz:Array Nat)(s:Bool)(v:Array (Int×Int×Int))(zero:fromLow (lowAt v 0)=(0,0,0))
 (step:∀i:Fin (r%58+126),part r zz s i.val v=true)(last:nearOKwith r (lowAt v (r%58+126)) s=true):nearOK r zz s=true:=by
 rw[near_ok_separate];unfold closeLow
 let f:=fun (a:Low)(j:Nat)=>blend a (nearCell (if r<58 then 0 else 1) (r%58) muls[r]! zz s j)
 have h(k:Nat)(b:k≤r%58+126):(List.range k).foldl f {}=lowAt v k:=by
  induction k with
  |zero=>exact (fromLow_injective zero).symm
  |succ k h=>rw[List.range_succ,List.foldl_append];change f ((List.range k).foldl f {}) k=_
             rw[h (by omega)];exact fromLow_injective (of_decide_eq_true (step ⟨k,by omega⟩))
 exact (congrArg (fun u=>nearOKwith r u s) (h _ (Nat.le_refl _))).trans last
end NearPartial
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
