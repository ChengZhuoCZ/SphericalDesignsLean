import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK21
import SphericalDesigns.Box954.ZK22
import SphericalDesigns.Box954.ZK23
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 1 3 n=zoneAmt 1 3 n) 0 5:=verifiedZ21
private theorem leaf1:Stripe (fun n=>zoneWord 1 3 n=zoneAmt 1 3 n) 5 5:=verifiedZ22
private theorem leaf2:Stripe (fun n=>zoneWord 1 3 n=zoneAmt 1 3 n) 10 5:=verifiedZ23
theorem all_Kernel13:Stripe (fun n=>zoneWord 1 3 n=zoneAmt 1 3 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
