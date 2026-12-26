import SphericalDesigns.Box954.CountSh0
import SphericalDesigns.Box954.CountSh1
import SphericalDesigns.Box954.CountSh2
import SphericalDesigns.Box954.CountSh3
import SphericalDesigns.Box954.CountSh4
import SphericalDesigns.Box954.CountSh5
import SphericalDesigns.Box954.CountSh6
import SphericalDesigns.Box954.CountSh7
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 48000
theorem radiusCountChecks(j:Fin 504):countBound j.val=true:=by
 have t:BoxCert.Stripe (fun u=>countBound u=true) 0 504:=(BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count0 (BoxCert.Stripe.join count8 count16)) (BoxCert.Stripe.join (BoxCert.Stripe.join count24 count32) (BoxCert.Stripe.join count40 count48))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count56 count64) (BoxCert.Stripe.join count72 count80)) (BoxCert.Stripe.join (BoxCert.Stripe.join count88 count96) (BoxCert.Stripe.join count104 count112)))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count120 count128) (BoxCert.Stripe.join count136 count144)) (BoxCert.Stripe.join (BoxCert.Stripe.join count152 count160) (BoxCert.Stripe.join count168 count176))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count184 count192) (BoxCert.Stripe.join count200 count208)) (BoxCert.Stripe.join (BoxCert.Stripe.join count216 count224) (BoxCert.Stripe.join count232 count240))))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count248 count256) (BoxCert.Stripe.join count264 count272)) (BoxCert.Stripe.join (BoxCert.Stripe.join count280 count288) (BoxCert.Stripe.join count296 count304))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count312 count320) (BoxCert.Stripe.join count328 count336)) (BoxCert.Stripe.join (BoxCert.Stripe.join count344 count352) (BoxCert.Stripe.join count360 count368)))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count376 count384) (BoxCert.Stripe.join count392 count400)) (BoxCert.Stripe.join (BoxCert.Stripe.join count408 count416) (BoxCert.Stripe.join count424 count432))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join count440 count448) (BoxCert.Stripe.join count456 count464)) (BoxCert.Stripe.join (BoxCert.Stripe.join count472 count480) (BoxCert.Stripe.join count488 count496))))))
 simpa only[Nat.zero_add] using t j
#print axioms radiusCountChecks
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
