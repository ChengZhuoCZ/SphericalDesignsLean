import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZL00
import SphericalDesigns.Box954.ZL01
import SphericalDesigns.Box954.ZL02
import SphericalDesigns.Box954.ZL03
import SphericalDesigns.Box954.ZL04
import SphericalDesigns.Box954.ZL05
import SphericalDesigns.Box954.ZL06
import SphericalDesigns.Box954.ZL07
import SphericalDesigns.Box954.ZL08
import SphericalDesigns.Box954.ZL09
import SphericalDesigns.Box954.ZL10
import SphericalDesigns.Box954.ZL11
import SphericalDesigns.Box954.ZL12
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 58 32:=light0
private theorem leaf1:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 90 32:=light1
private theorem leaf2:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 122 32:=light2
private theorem leaf3:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 154 32:=light3
private theorem leaf4:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 186 32:=light4
private theorem leaf5:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 218 32:=light5
private theorem leaf6:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 250 32:=light6
private theorem leaf7:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 282 32:=light7
private theorem leaf8:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 314 32:=light8
private theorem leaf9:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 346 32:=light9
private theorem leaf10:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 378 32:=light10
private theorem leaf11:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 410 32:=light11
private theorem leaf12:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 442 4:=light12
theorem all_LightAll:Stripe (fun j=>∀c:Fin 2,farLight c.val j=true) 58 388:=(Stripe.join (Stripe.join (Stripe.join leaf0 (Stripe.join leaf1 leaf2)) (Stripe.join leaf3 (Stripe.join leaf4 leaf5))) (Stripe.join (Stripe.join leaf6 (Stripe.join leaf7 leaf8)) (Stripe.join (Stripe.join leaf9 leaf10) (Stripe.join leaf11 leaf12))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
