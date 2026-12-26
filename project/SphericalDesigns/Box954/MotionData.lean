import Mathlib.Data.Nat.Factorial.Basic
import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def offRadius(d:Nat):Rat:=
 if d==0 then 8/100 else if d==1 then 25/100 else if d==2 then 68/100 else if d==3 then 86/100 else 90/100
def radius:Rat:=85/1000
def motionW(d n:Nat):Rat:=
 let t:=offRadius d
 (13/100)*t^n/n.factorial+(if n=0 then 0 else (t+radius)^(n-1)/(2*(n-1).factorial))
def seat(j:Nat):Nat:=min j (min (503-j) 125)
def checkM(j n:Nat):Bool:=
 decide (motionW (seat j) n*radius^2≤(unp cells[j]!.2.2 n:Rat)/srcs)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
