import SphericalDesigns.Box954.Ports.Witness
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem v0 : Stripe (ineqCap 14) 0 1:=by unfold Stripe;decide +kernel
private theorem v1 : Stripe (ineqCap 14) 1 1:=by unfold Stripe;decide +kernel
private theorem v2 : Stripe (ineqCap 14) 2 1:=by unfold Stripe;decide +kernel
private theorem v3 : Stripe (ineqCap 14) 3 1:=by unfold Stripe;decide +kernel
private theorem v4 : Stripe (ineqCap 14) 4 1:=by unfold Stripe;decide +kernel
private theorem v5 : Stripe (ineqCap 14) 5 1:=by unfold Stripe;decide +kernel
private theorem v6 : Stripe (ineqCap 14) 6 1:=by unfold Stripe;decide +kernel
private theorem v7 : Stripe (ineqCap 14) 7 1:=by unfold Stripe;decide +kernel
private theorem v8 : Stripe (ineqCap 14) 8 1:=by unfold Stripe;decide +kernel
private theorem v9 : Stripe (ineqCap 14) 9 1:=by unfold Stripe;decide +kernel
private theorem v10 : Stripe (ineqCap 14) 10 1:=by unfold Stripe;decide +kernel
private theorem v11 : Stripe (ineqCap 14) 11 1:=by unfold Stripe;decide +kernel
private theorem v12 : Stripe (ineqCap 14) 12 1:=by unfold Stripe;decide +kernel
private theorem v13 : Stripe (ineqCap 14) 13 1:=by unfold Stripe;decide +kernel
private theorem v14 : Stripe (ineqCap 14) 14 1:=by unfold Stripe;decide +kernel
theorem P14_orders : Stripe (ineqCap 14) 0 15:=(Stripe.join (Stripe.join (Stripe.join v0 (Stripe.join v1 v2)) (Stripe.join (Stripe.join v3 v4) (Stripe.join v5 v6))) (Stripe.join (Stripe.join (Stripe.join v7 v8) (Stripe.join v9 v10)) (Stripe.join (Stripe.join v11 v12) (Stripe.join v13 v14))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
