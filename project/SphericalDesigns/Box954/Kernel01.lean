import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK03
import SphericalDesigns.Box954.ZK04
import SphericalDesigns.Box954.ZK05
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 0 1 n=zoneAmt 0 1 n) 0 5:=verifiedZ3
private theorem leaf1:Stripe (fun n=>zoneWord 0 1 n=zoneAmt 0 1 n) 5 5:=verifiedZ4
private theorem leaf2:Stripe (fun n=>zoneWord 0 1 n=zoneAmt 0 1 n) 10 5:=verifiedZ5
theorem all_Kernel01:Stripe (fun n=>zoneWord 0 1 n=zoneAmt 0 1 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
