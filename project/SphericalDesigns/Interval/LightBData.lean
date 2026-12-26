import SphericalDesigns.Interval.LightGeometryData
namespace SphereCert.Geometry
def folded (a:Nat):Nat:=min a (piCell-a)
def blueSite (L q a:Nat):Bool:=
  let x:=folded a
  decide (13≤q ∧ 0<x ∧ a<piCell ∧
    150*den^3*q+78*L*x^3<468*L*den^2*x)
def blueGeometry (t:Nat) (gs:List Ring):Bool:=
  let L:=t+1
  decide ((gs.map (fun g=>g.q+g.r)).sum=L^2) &&
  (gs.all fun g=>blueSite L g.q g.a &&
    (if g.r=0 then g.q%2==1 else g.r==g.q && decide (g.a≤g.b) && blueSite L g.r g.b)) &&
  ((gs.zip gs.tail).all (pairGood L))
def BlueRange (a b:Nat) : Prop:=
  ∀t:Nat,a≤t → t≤b → ∃gs:List Ring,blueGeometry t gs=true
theorem joinBlue {a b c:Nat} (p:BlueRange a b) (q:BlueRange (b+1) c):BlueRange a c:=by
  intro t hl hu
  if h:t≤b then exact p t hl h else exact q t (by omega) hu
end SphereCert.Geometry
