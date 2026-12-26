import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK06
import SphericalDesigns.Box954.ZK07
import SphericalDesigns.Box954.ZK08
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 0 2 n=zoneAmt 0 2 n) 0 5:=verifiedZ6
private theorem leaf1:Stripe (fun n=>zoneWord 0 2 n=zoneAmt 0 2 n) 5 5:=verifiedZ7
private theorem leaf2:Stripe (fun n=>zoneWord 0 2 n=zoneAmt 0 2 n) 10 5:=verifiedZ8
theorem all_Kernel02:Stripe (fun n=>zoneWord 0 2 n=zoneAmt 0 2 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
