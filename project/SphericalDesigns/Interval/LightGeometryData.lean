import Std
namespace SphereCert.Geometry
structure Ring where
  q : Nat
  a : Nat
  r : Nat
  b : Nat
deriving DecidableEq, Inhabited
def den : Nat:=2^52
def piCell : Nat:=314159*den/100000
def clipped (a:Nat):Nat:=min den (min a (piCell-a))
def siteGood (L q a:Nat):Bool:=
  let x:=clipped a
  decide (0<x ∧ a<piCell ∧
    12*den^3+L*x^3<4*L*den^2*x ∧
    4*den^3*q+4*L*x^3<16*L*den^2*x)
def lastA (g:Ring):Nat:=if g.r=0 then g.a else g.b
def shapeGood (L n i:Nat) (g:Ring):Bool:=
  decide (13≤g.q ∧ g.q≤2*L ∧ g.r≤2*L ∧
   (if i=0 ∨ i+1=n then g.q=13 ∧ g.r=0
    else if i=n/2 then L<g.q ∧ L<g.r ∧ 2*L*g.a+den<2*L*g.b
    else 15≤g.q ∧ g.r=g.q ∧ g.a≤g.b))
def pairGood (L:Nat) (p:Ring×Ring):Bool:=decide (lastA p.1 * L+den <p.2.a*L)
def verifyGeometry (t:Nat) (gs:List Ring):Bool:=
  let L:=t+1
  let n:=gs.length
  decide (3≤n ∧ n<L ∧ (gs.map (fun g=>g.q+g.r)).sum=L^2) &&
  (gs.all fun g=>siteGood L g.q g.a && (g.r==0 || siteGood L g.r g.b)) &&
  (gs.zipIdx.all fun p=>shapeGood L n p.2 p.1) &&
  ((gs.zip gs.tail).all (pairGood L))
/-- Fixed layout, not a hash. 11 bits for each count, 54 bits each for the two angles. -/
def unpack (v:Nat):Ring:=
  ⟨v%2048, (v/2^22)%2^54,(v/2048)%2048, v/2^76⟩
structure CertifiedGeometry where
  t:Nat
  rows:List Ring
  ok:verifyGeometry t rows=true
def GeometryRange (a b:Nat) : Prop :=
  ∀t:Nat, a≤t → t≤b → ∃gs:List Ring,verifyGeometry t gs=true
theorem joinRanges {a b c:Nat} (p:GeometryRange a b) (q:GeometryRange (b+1) c) :
    GeometryRange a c := by
  intro t hl hu
  if h:t≤b then exact p t hl h else exact q t (by omega) hu
end SphereCert.Geometry
