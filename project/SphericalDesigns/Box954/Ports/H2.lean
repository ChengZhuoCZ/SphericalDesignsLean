import SphericalDesigns.Box954.Ports.Cells.H2C00
import SphericalDesigns.Box954.Ports.Cells.H2C01
import SphericalDesigns.Box954.Ports.Cells.H2C02
import SphericalDesigns.Box954.Ports.Cells.H2C03
import SphericalDesigns.Box954.Ports.Cells.H2C04
import SphericalDesigns.Box954.Ports.Cells.H2C05
import SphericalDesigns.Box954.Ports.Cells.H2C06
import SphericalDesigns.Box954.Ports.Cells.H2C07
import SphericalDesigns.Box954.Ports.Cells.H2C08
import SphericalDesigns.Box954.Ports.Cells.H2C09
import SphericalDesigns.Box954.Ports.Cells.H2C10
import SphericalDesigns.Box954.Ports.Cells.H2C11
import SphericalDesigns.Box954.Ports.Cells.H2C12
import SphericalDesigns.Box954.Ports.Cells.H2C13
import SphericalDesigns.Box954.Ports.Cells.H2C14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem H2_orders : Stripe (ineqHalf 2) 0 15:=(Stripe.join (Stripe.join (Stripe.join H2C00 (Stripe.join H2C01 H2C02)) (Stripe.join (Stripe.join H2C03 H2C04) (Stripe.join H2C05 H2C06))) (Stripe.join (Stripe.join (Stripe.join H2C07 H2C08) (Stripe.join H2C09 H2C10)) (Stripe.join (Stripe.join H2C11 H2C12) (Stripe.join H2C13 H2C14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
