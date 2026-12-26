import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK15
import SphericalDesigns.Box954.ZK16
import SphericalDesigns.Box954.ZK17
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 1 1 n=zoneAmt 1 1 n) 0 5:=verifiedZ15
private theorem leaf1:Stripe (fun n=>zoneWord 1 1 n=zoneAmt 1 1 n) 5 5:=verifiedZ16
private theorem leaf2:Stripe (fun n=>zoneWord 1 1 n=zoneAmt 1 1 n) 10 5:=verifiedZ17
theorem all_Kernel11:Stripe (fun n=>zoneWord 1 1 n=zoneAmt 1 1 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
