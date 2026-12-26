import SphericalDesigns.Box954.Ports.Cells.H3C00
import SphericalDesigns.Box954.Ports.Cells.H3C01
import SphericalDesigns.Box954.Ports.Cells.H3C02
import SphericalDesigns.Box954.Ports.Cells.H3C03
import SphericalDesigns.Box954.Ports.Cells.H3C04
import SphericalDesigns.Box954.Ports.Cells.H3C05
import SphericalDesigns.Box954.Ports.Cells.H3C06
import SphericalDesigns.Box954.Ports.Cells.H3C07
import SphericalDesigns.Box954.Ports.Cells.H3C08
import SphericalDesigns.Box954.Ports.Cells.H3C09
import SphericalDesigns.Box954.Ports.Cells.H3C10
import SphericalDesigns.Box954.Ports.Cells.H3C11
import SphericalDesigns.Box954.Ports.Cells.H3C12
import SphericalDesigns.Box954.Ports.Cells.H3C13
import SphericalDesigns.Box954.Ports.Cells.H3C14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem H3_orders : Stripe (ineqHalf 3) 0 15:=(Stripe.join (Stripe.join (Stripe.join H3C00 (Stripe.join H3C01 H3C02)) (Stripe.join (Stripe.join H3C03 H3C04) (Stripe.join H3C05 H3C06))) (Stripe.join (Stripe.join (Stripe.join H3C07 H3C08) (Stripe.join H3C09 H3C10)) (Stripe.join (Stripe.join H3C11 H3C12) (Stripe.join H3C13 H3C14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
