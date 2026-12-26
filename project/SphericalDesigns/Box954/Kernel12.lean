import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK18
import SphericalDesigns.Box954.ZK19
import SphericalDesigns.Box954.ZK20
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 1 2 n=zoneAmt 1 2 n) 0 5:=verifiedZ18
private theorem leaf1:Stripe (fun n=>zoneWord 1 2 n=zoneAmt 1 2 n) 5 5:=verifiedZ19
private theorem leaf2:Stripe (fun n=>zoneWord 1 2 n=zoneAmt 1 2 n) 10 5:=verifiedZ20
theorem all_Kernel12:Stripe (fun n=>zoneWord 1 2 n=zoneAmt 1 2 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
