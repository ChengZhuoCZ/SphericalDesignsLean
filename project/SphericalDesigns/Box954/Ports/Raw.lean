import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def rawCap(n:Nat)(j:Int):Int:=if 0≤j ∧ j<504 then maxSrc cells[j.toNat]! n else 0
def cropped(c:Nat)(d:Int)(n:Nat):Int:=
 ((List.range 250).map (fun (a:Nat)=>let k:Int:=(a:Int)-125
  absI (kfun c n k)*rawCap n (d-k))).sum
def up(c:Nat)(d:Int):Rat:=(((List.range 15).map (cropped c d)).sum:Rat)/(dex*srcs)
def edge(i:Nat):Int:=if i<11 then -(i:Int)-1 else 504+((i-11:Nat):Int)
def capOK(i:Nat):Bool:=decide (up 1 (edge i)+ep<ext)
def slotY(s:Bool):Int:=if s then 503 else 0
def Ycheck(s:Bool):Bool:=decide (up 1 (slotY s)<385/1000)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
