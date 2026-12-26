import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK09
import SphericalDesigns.Box954.ZK10
import SphericalDesigns.Box954.ZK11
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 0 3 n=zoneAmt 0 3 n) 0 5:=verifiedZ9
private theorem leaf1:Stripe (fun n=>zoneWord 0 3 n=zoneAmt 0 3 n) 5 5:=verifiedZ10
private theorem leaf2:Stripe (fun n=>zoneWord 0 3 n=zoneAmt 0 3 n) 10 5:=verifiedZ11
theorem all_Kernel03:Stripe (fun n=>zoneWord 0 3 n=zoneAmt 0 3 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
