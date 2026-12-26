import SphericalDesigns.Box954.CountGapBase
import SphericalDesigns.Box954.Stripes
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxHeartbeats 0
set_option maxRecDepth 48000
theorem count0: BoxCert.Stripe (fun u=>countBound u=true) 0 8:=by unfold BoxCert.Stripe;decide +kernel
theorem count8: BoxCert.Stripe (fun u=>countBound u=true) 8 8:=by unfold BoxCert.Stripe;decide +kernel
theorem count16: BoxCert.Stripe (fun u=>countBound u=true) 16 8:=by unfold BoxCert.Stripe;decide +kernel
theorem count24: BoxCert.Stripe (fun u=>countBound u=true) 24 8:=by unfold BoxCert.Stripe;decide +kernel
theorem count32: BoxCert.Stripe (fun u=>countBound u=true) 32 8:=by unfold BoxCert.Stripe;decide +kernel
theorem count40: BoxCert.Stripe (fun u=>countBound u=true) 40 8:=by unfold BoxCert.Stripe;decide +kernel
theorem count48: BoxCert.Stripe (fun u=>countBound u=true) 48 8:=by unfold BoxCert.Stripe;decide +kernel
theorem count56: BoxCert.Stripe (fun u=>countBound u=true) 56 8:=by unfold BoxCert.Stripe;decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
