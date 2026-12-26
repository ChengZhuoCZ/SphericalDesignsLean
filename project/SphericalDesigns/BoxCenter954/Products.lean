import SphericalDesigns.BoxCenter954.Words
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
set_option maxHeartbeats 0
set_option maxRecDepth 65536

def pairOK(h c:Nat):Bool:=decide (
 code 505 CW[(if c=0 then 0 else 2)]!*code 505 VW[h*2]!+
 code 505 CW[(if c=0 then 1 else 0)]!*code 505 VW[h*2+1]! = code 1010 RW[h*2+c]!)
theorem checks:∀h:Fin 3,∀c:Fin 2,pairOK h.val c.val=true:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
