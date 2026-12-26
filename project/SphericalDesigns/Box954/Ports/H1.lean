import SphericalDesigns.Box954.Ports.Cells.H1C00
import SphericalDesigns.Box954.Ports.Cells.H1C01
import SphericalDesigns.Box954.Ports.Cells.H1C02
import SphericalDesigns.Box954.Ports.Cells.H1C03
import SphericalDesigns.Box954.Ports.Cells.H1C04
import SphericalDesigns.Box954.Ports.Cells.H1C05
import SphericalDesigns.Box954.Ports.Cells.H1C06
import SphericalDesigns.Box954.Ports.Cells.H1C07
import SphericalDesigns.Box954.Ports.Cells.H1C08
import SphericalDesigns.Box954.Ports.Cells.H1C09
import SphericalDesigns.Box954.Ports.Cells.H1C10
import SphericalDesigns.Box954.Ports.Cells.H1C11
import SphericalDesigns.Box954.Ports.Cells.H1C12
import SphericalDesigns.Box954.Ports.Cells.H1C13
import SphericalDesigns.Box954.Ports.Cells.H1C14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem H1_orders : Stripe (ineqHalf 1) 0 15:=(Stripe.join (Stripe.join (Stripe.join H1C00 (Stripe.join H1C01 H1C02)) (Stripe.join (Stripe.join H1C03 H1C04) (Stripe.join H1C05 H1C06))) (Stripe.join (Stripe.join (Stripe.join H1C07 H1C08) (Stripe.join H1C09 H1C10)) (Stripe.join (Stripe.join H1C11 H1C12) (Stripe.join H1C13 H1C14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
