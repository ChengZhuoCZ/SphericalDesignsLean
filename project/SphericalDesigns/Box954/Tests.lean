import SphericalDesigns.Box954.Tables
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536

def unp(x i:Nat):Int:=Int.ofNat ((x >>> (32*i)) % 2^32)-2^31
def dig(x i:Nat):Int:=Int.ofNat ((x >>> (104*i)) % 2^104)-2^103
def kfun(c n:Nat)(k:Int):Int:=
 if -125≤k ∧ k<125 then ks[(k+125).toNat*30+(1-c)*15+n]! else 0
def cfun(c s:Nat)(k:Int):Int:=
 if -125≤k ∧ k<125 then cs[(k+125).toNat*3+(if c==s then 0 else c+1)]! else 0
def termQ(c d:Nat)(mu:Int)(zz:Array Nat)(j n:Nat):Int:=
 (mux*kfun c n ((d:Int)-(j:Int))-mu*kfun 1 n (-(j:Int)))*dex+
    mux*(if j<125 then dig zz[n]! (124-j) else 0)
structure Low where
  lo:Int:=0
  hi:Int:=0
  mot:Int:=0
deriving Inhabited
def addCell(q:Int)(V:Triple)(n:Nat)(a:Low):Low:=
 let l:=q*unp V.1 n
 let h:=q*unp V.2.1 n
 ⟨a.lo+min l h,a.hi+max l h,a.mot+(q.natAbs:Int)*unp V.2.2 n⟩
def nearCell(c d:Nat)(mu:Int)(zz:Array Nat)(side:Bool)(j:Nat):Low:=
 let v:=cells[if side then 503-j else j]!
 (List.range 15).foldl (fun a n=>addCell (termQ c d mu zz j n) v n a) {}
def blend(a b:Low):Low:=⟨a.lo+b.lo,a.hi+b.hi,max a.mot b.mot⟩
def closeLow(c d:Nat)(mu:Int)(zz:Array Nat)(side:Bool):Low:=
 (List.range (d+126)).foldl (fun a j=>blend a (nearCell c d mu zz side j)) {}
def absI(x:Int):Int:=x.natAbs
def absR(x:Rat):Rat:=max (-x) x
def maxSrc(v:Triple)(n:Nat):Int:=max (-(unp v.1 n)) (unp v.2.1 n)+unp v.2.2 n
def boundRad(c:Nat)(d:Int):Int:=
 let a:Nat:=(d-124).toNat
 let b:Nat:=min 504 (d+126).toNat
 (List.range (b-a)).foldl (fun t i=>
  let j:=a+i
  let v:=cells[j]!
  let w:=cells[503-j]!
  t+(List.range 15).foldl (fun p n=>
    p+absI (kfun c n (d-(j:Int)))*max (maxSrc v n) (maxSrc w n)) 0) 0
def income(c d:Nat)(mu:Int):Int:=
 (List.range (min (d+1) 380)).foldl (fun t i=>
 let j:Nat:=i+125
 t+(List.range 2).foldl (fun a s=>a+absI (mux*cfun c s ((d:Int)-(j:Int))-mu*cfun 1 s (-(j:Int)))) 0) 0
def bas(c j:Nat):Rat:=(bs[c*504+j]!:Rat)/bd
def wes(c j:Nat):Rat:=(ws[c*504+j]!:Rat)/(ss*dex)
def rangeB(c d:Nat):Rat×Rat:=
 let v:=bounds[d]!
 if c==0 then ((v.1:Rat)/10^6,(v.2.1:Rat)/10^6) else ((v.2.2.1:Rat)/10^6,(v.2.2.2:Rat)/10^6)
def ep:Rat:=6/10^7
def eB:Rat:=14/10^6
def ea:Rat:=45/10^8
def amp:Rat:=(63/10)/(1087/10^6-ea)
def ext:Rat:=29/100
def rr(c:Nat):Rat:=if c==0 then 1584/1000 else 6342/1000
def nearOK(r:Nat)(zz:Array Nat)(side:Bool):Bool:=
 let c:=if r<58 then 0 else 1
 let d:=r%58
 let u:=muls[r]!
 let mu:Rat:=(u:Rat)/mux
 let y:=closeLow c d u zz side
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
def farOK(c j:Nat):Bool:=
 let rad:Rat:=(boundRad c (j:Int):Rat)/(dex*srcs)+ep+(295/100)*ext*rr c
 let u:=absR (bas c j)+eB+rad+amp*(absR (wes c j)+absR (wes c (503-j))+2*ea)
 let p:=rangeB c (min j (min (503-j) 125))
 decide (p.1 < -u ∧ u < p.2)
def exteriorOK(c d:Nat):Bool:=
 decide ((boundRad c (-(d:Int)-1):Rat)/(dex*srcs)+ep<ext)
def massU:Rat:=
 (List.foldl max 0 ([0,503].flatMap (fun j=>[targetLo,targetHi].map (fun x=>absR (x-bas 1 j)))))+eB+
 (max (boundRad 1 0) (boundRad 1 503):Rat)/(dex*srcs)+ep+rr 1*(295/100)*ext
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
