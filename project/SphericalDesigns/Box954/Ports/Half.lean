import SphericalDesigns.Box954.Ports.Raw
import SphericalDesigns.Box954.Zones
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def survives(c:Nat)(south:Bool)(k:Int):Bool:=let t:Int:=if c=0 then 1 else 12
 decide (t ≤ (if south then k else -k))
def halfBand(c:Nat)(south:Bool)(n:Nat):Int:=((List.range 250).map (fun (i:Nat)=>
 let k:Int:=(i:Int)-125
 if survives c south k then absI (kfun c n k)*allSrc[n]! else 0)).sum
def halfCharge(c:Nat)(south:Bool):Rat:=(((List.range 15).map (halfBand c south)).sum:Rat)/(dex*srcs)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
