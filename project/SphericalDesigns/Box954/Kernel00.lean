import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZK00
import SphericalDesigns.Box954.ZK01
import SphericalDesigns.Box954.ZK02
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun n=>zoneWord 0 0 n=zoneAmt 0 0 n) 0 5:=verifiedZ0
private theorem leaf1:Stripe (fun n=>zoneWord 0 0 n=zoneAmt 0 0 n) 5 5:=verifiedZ1
private theorem leaf2:Stripe (fun n=>zoneWord 0 0 n=zoneAmt 0 0 n) 10 5:=verifiedZ2
theorem all_Kernel00:Stripe (fun n=>zoneWord 0 0 n=zoneAmt 0 0 n) 0 15:=(Stripe.join leaf0 (Stripe.join leaf1 leaf2))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
