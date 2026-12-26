import SphericalDesigns.Box954.Ports.Cells.P08C00
import SphericalDesigns.Box954.Ports.Cells.P08C01
import SphericalDesigns.Box954.Ports.Cells.P08C02
import SphericalDesigns.Box954.Ports.Cells.P08C03
import SphericalDesigns.Box954.Ports.Cells.P08C04
import SphericalDesigns.Box954.Ports.Cells.P08C05
import SphericalDesigns.Box954.Ports.Cells.P08C06
import SphericalDesigns.Box954.Ports.Cells.P08C07
import SphericalDesigns.Box954.Ports.Cells.P08C08
import SphericalDesigns.Box954.Ports.Cells.P08C09
import SphericalDesigns.Box954.Ports.Cells.P08C10
import SphericalDesigns.Box954.Ports.Cells.P08C11
import SphericalDesigns.Box954.Ports.Cells.P08C12
import SphericalDesigns.Box954.Ports.Cells.P08C13
import SphericalDesigns.Box954.Ports.Cells.P08C14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem P08_orders : Stripe (ineqCap 8) 0 15:=(Stripe.join (Stripe.join (Stripe.join P08C00 (Stripe.join P08C01 P08C02)) (Stripe.join (Stripe.join P08C03 P08C04) (Stripe.join P08C05 P08C06))) (Stripe.join (Stripe.join (Stripe.join P08C07 P08C08) (Stripe.join P08C09 P08C10)) (Stripe.join (Stripe.join P08C11 P08C12) (Stripe.join P08C13 P08C14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
