import SphericalDesigns.Box954.Masks.Kernel
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
def level(j:Nat):Nat:=min j (503-j)
def cn(d:Nat):Nat:=if d=0 then 8 else if d=1 then 25 else if d=2 then 68 else if d=3 then 86 else 90
def un(d:Nat):Nat:=if d=1 ∨ d=2 ∨ d=5 then 140 else 143
def denom:Nat:=2018*1000000*954*100
def pivot(d p:Nat):Nat:=(4*d+3)*p*954*100
def tol(d:Nat):Nat:=cn d*2018*1000000
def ln(d:Nat):Nat:=pivot d 3141592-tol d
def hn(d:Nat):Nat:=pivot d 3141593+tol d
def lowCheck(j:Nat):Prop:=
 let d:=level j;let q:=qA j
 0<ln d ∧ tol d ≤ pivot d 3141592 ∧
 5*(d+1)≤q ∧ (un d*954≤100*q ∨
 un d*954*(120*hn d*denom^4+(hn d)^5) ≤100*q*120*denom^5+un d*954*20*(ln d)^3*denom^2)
instance(j:Nat):Decidable (lowCheck j):=by unfold lowCheck;infer_instance
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial.Lanes
