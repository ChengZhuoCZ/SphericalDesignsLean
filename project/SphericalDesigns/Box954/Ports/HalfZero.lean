import SphericalDesigns.Box954.Ports.Witness
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem v0 : Stripe (ineqHalf 0) 0 1:=by unfold Stripe;decide +kernel
private theorem v1 : Stripe (ineqHalf 0) 1 1:=by unfold Stripe;decide +kernel
private theorem v2 : Stripe (ineqHalf 0) 2 1:=by unfold Stripe;decide +kernel
private theorem v3 : Stripe (ineqHalf 0) 3 1:=by unfold Stripe;decide +kernel
private theorem v4 : Stripe (ineqHalf 0) 4 1:=by unfold Stripe;decide +kernel
private theorem v5 : Stripe (ineqHalf 0) 5 1:=by unfold Stripe;decide +kernel
private theorem v6 : Stripe (ineqHalf 0) 6 1:=by unfold Stripe;decide +kernel
private theorem v7 : Stripe (ineqHalf 0) 7 1:=by unfold Stripe;decide +kernel
private theorem v8 : Stripe (ineqHalf 0) 8 1:=by unfold Stripe;decide +kernel
private theorem v9 : Stripe (ineqHalf 0) 9 1:=by unfold Stripe;decide +kernel
private theorem v10 : Stripe (ineqHalf 0) 10 1:=by unfold Stripe;decide +kernel
private theorem v11 : Stripe (ineqHalf 0) 11 1:=by unfold Stripe;decide +kernel
private theorem v12 : Stripe (ineqHalf 0) 12 1:=by unfold Stripe;decide +kernel
private theorem v13 : Stripe (ineqHalf 0) 13 1:=by unfold Stripe;decide +kernel
private theorem v14 : Stripe (ineqHalf 0) 14 1:=by unfold Stripe;decide +kernel
theorem HalfZero_orders : Stripe (ineqHalf 0) 0 15:=(Stripe.join (Stripe.join (Stripe.join v0 (Stripe.join v1 v2)) (Stripe.join (Stripe.join v3 v4) (Stripe.join v5 v6))) (Stripe.join (Stripe.join (Stripe.join v7 v8) (Stripe.join v9 v10)) (Stripe.join (Stripe.join v11 v12) (Stripe.join v13 v14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
