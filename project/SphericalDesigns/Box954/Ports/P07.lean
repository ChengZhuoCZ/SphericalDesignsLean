import SphericalDesigns.Box954.Ports.Cells.P07C00
import SphericalDesigns.Box954.Ports.Cells.P07C01
import SphericalDesigns.Box954.Ports.Cells.P07C02
import SphericalDesigns.Box954.Ports.Cells.P07C03
import SphericalDesigns.Box954.Ports.Cells.P07C04
import SphericalDesigns.Box954.Ports.Cells.P07C05
import SphericalDesigns.Box954.Ports.Cells.P07C06
import SphericalDesigns.Box954.Ports.Cells.P07C07
import SphericalDesigns.Box954.Ports.Cells.P07C08
import SphericalDesigns.Box954.Ports.Cells.P07C09
import SphericalDesigns.Box954.Ports.Cells.P07C10
import SphericalDesigns.Box954.Ports.Cells.P07C11
import SphericalDesigns.Box954.Ports.Cells.P07C12
import SphericalDesigns.Box954.Ports.Cells.P07C13
import SphericalDesigns.Box954.Ports.Cells.P07C14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem P07_orders : Stripe (ineqCap 7) 0 15:=(Stripe.join (Stripe.join (Stripe.join P07C00 (Stripe.join P07C01 P07C02)) (Stripe.join (Stripe.join P07C03 P07C04) (Stripe.join P07C05 P07C06))) (Stripe.join (Stripe.join (Stripe.join P07C07 P07C08) (Stripe.join P07C09 P07C10)) (Stripe.join (Stripe.join P07C11 P07C12) (Stripe.join P07C13 P07C14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
