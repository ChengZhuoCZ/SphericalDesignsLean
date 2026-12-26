import SphericalDesigns.Box954.Ports.Witness
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem v0 : Stripe (ineqCap 16) 0 1:=by unfold Stripe;decide +kernel
private theorem v1 : Stripe (ineqCap 16) 1 1:=by unfold Stripe;decide +kernel
private theorem v2 : Stripe (ineqCap 16) 2 1:=by unfold Stripe;decide +kernel
private theorem v3 : Stripe (ineqCap 16) 3 1:=by unfold Stripe;decide +kernel
private theorem v4 : Stripe (ineqCap 16) 4 1:=by unfold Stripe;decide +kernel
private theorem v5 : Stripe (ineqCap 16) 5 1:=by unfold Stripe;decide +kernel
private theorem v6 : Stripe (ineqCap 16) 6 1:=by unfold Stripe;decide +kernel
private theorem v7 : Stripe (ineqCap 16) 7 1:=by unfold Stripe;decide +kernel
private theorem v8 : Stripe (ineqCap 16) 8 1:=by unfold Stripe;decide +kernel
private theorem v9 : Stripe (ineqCap 16) 9 1:=by unfold Stripe;decide +kernel
private theorem v10 : Stripe (ineqCap 16) 10 1:=by unfold Stripe;decide +kernel
private theorem v11 : Stripe (ineqCap 16) 11 1:=by unfold Stripe;decide +kernel
private theorem v12 : Stripe (ineqCap 16) 12 1:=by unfold Stripe;decide +kernel
private theorem v13 : Stripe (ineqCap 16) 13 1:=by unfold Stripe;decide +kernel
private theorem v14 : Stripe (ineqCap 16) 14 1:=by unfold Stripe;decide +kernel
theorem P16_orders : Stripe (ineqCap 16) 0 15:=(Stripe.join (Stripe.join (Stripe.join v0 (Stripe.join v1 v2)) (Stripe.join (Stripe.join v3 v4) (Stripe.join v5 v6))) (Stripe.join (Stripe.join (Stripe.join v7 v8) (Stripe.join v9 v10)) (Stripe.join (Stripe.join v11 v12) (Stripe.join v13 v14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
