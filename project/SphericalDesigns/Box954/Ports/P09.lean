import SphericalDesigns.Box954.Ports.Cells.P09C00
import SphericalDesigns.Box954.Ports.Cells.P09C01
import SphericalDesigns.Box954.Ports.Cells.P09C02
import SphericalDesigns.Box954.Ports.Cells.P09C03
import SphericalDesigns.Box954.Ports.Cells.P09C04
import SphericalDesigns.Box954.Ports.Cells.P09C05
import SphericalDesigns.Box954.Ports.Cells.P09C06
import SphericalDesigns.Box954.Ports.Cells.P09C07
import SphericalDesigns.Box954.Ports.Cells.P09C08
import SphericalDesigns.Box954.Ports.Cells.P09C09
import SphericalDesigns.Box954.Ports.Cells.P09C10
import SphericalDesigns.Box954.Ports.Cells.P09C11
import SphericalDesigns.Box954.Ports.Cells.P09C12
import SphericalDesigns.Box954.Ports.Cells.P09C13
import SphericalDesigns.Box954.Ports.Cells.P09C14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem P09_orders : Stripe (ineqCap 9) 0 15:=(Stripe.join (Stripe.join (Stripe.join P09C00 (Stripe.join P09C01 P09C02)) (Stripe.join (Stripe.join P09C03 P09C04) (Stripe.join P09C05 P09C06))) (Stripe.join (Stripe.join (Stripe.join P09C07 P09C08) (Stripe.join P09C09 P09C10)) (Stripe.join (Stripe.join P09C11 P09C12) (Stripe.join P09C13 P09C14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
