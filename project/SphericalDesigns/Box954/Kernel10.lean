import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK12
import SphericalDesigns.Box954.ZK13
import SphericalDesigns.Box954.ZK14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 1 0 n=zoneAmt 1 0 n) 0 5:=verifiedZ12
private theorem leaf1:Stripe (fun n=>zoneWord 1 0 n=zoneAmt 1 0 n) 5 5:=verifiedZ13
private theorem leaf2:Stripe (fun n=>zoneWord 1 0 n=zoneAmt 1 0 n) 10 5:=verifiedZ14
theorem all_Kernel10:Stripe (fun n=>zoneWord 1 0 n=zoneAmt 1 0 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
