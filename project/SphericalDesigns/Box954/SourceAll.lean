import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZS00
import SphericalDesigns.Box954.ZS01
import SphericalDesigns.Box954.ZS02
import SphericalDesigns.Box954.ZS03
import SphericalDesigns.Box954.ZS04
import SphericalDesigns.Box954.ZS05
import SphericalDesigns.Box954.ZS06
import SphericalDesigns.Box954.ZS07
import SphericalDesigns.Box954.ZS08
import SphericalDesigns.Box954.ZS09
import SphericalDesigns.Box954.ZS10
import SphericalDesigns.Box954.ZS11
import SphericalDesigns.Box954.ZS12
import SphericalDesigns.Box954.ZS13
import SphericalDesigns.Box954.ZS14
import SphericalDesigns.Box954.ZS15
import SphericalDesigns.Box954.ZS16
import SphericalDesigns.Box954.ZS17
import SphericalDesigns.Box954.ZS18
import SphericalDesigns.Box954.ZS19
import SphericalDesigns.Box954.ZS20
import SphericalDesigns.Box954.ZS21
import SphericalDesigns.Box954.ZS22
import SphericalDesigns.Box954.ZS23
import SphericalDesigns.Box954.ZS24
import SphericalDesigns.Box954.ZS25
import SphericalDesigns.Box954.ZS26
import SphericalDesigns.Box954.ZS27
import SphericalDesigns.Box954.ZS28
import SphericalDesigns.Box954.ZS29
import SphericalDesigns.Box954.ZS30
import SphericalDesigns.Box954.ZS31
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
private theorem leaf0:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 0 16:=actualCap0
private theorem leaf1:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 16 16:=actualCap1
private theorem leaf2:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 32 16:=actualCap2
private theorem leaf3:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 48 16:=actualCap3
private theorem leaf4:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 64 16:=actualCap4
private theorem leaf5:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 80 16:=actualCap5
private theorem leaf6:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 96 16:=actualCap6
private theorem leaf7:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 112 16:=actualCap7
private theorem leaf8:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 128 16:=actualCap8
private theorem leaf9:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 144 16:=actualCap9
private theorem leaf10:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 160 16:=actualCap10
private theorem leaf11:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 176 16:=actualCap11
private theorem leaf12:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 192 16:=actualCap12
private theorem leaf13:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 208 16:=actualCap13
private theorem leaf14:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 224 16:=actualCap14
private theorem leaf15:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 240 16:=actualCap15
private theorem leaf16:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 256 16:=actualCap16
private theorem leaf17:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 272 16:=actualCap17
private theorem leaf18:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 288 16:=actualCap18
private theorem leaf19:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 304 16:=actualCap19
private theorem leaf20:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 320 16:=actualCap20
private theorem leaf21:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 336 16:=actualCap21
private theorem leaf22:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 352 16:=actualCap22
private theorem leaf23:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 368 16:=actualCap23
private theorem leaf24:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 384 16:=actualCap24
private theorem leaf25:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 400 16:=actualCap25
private theorem leaf26:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 416 16:=actualCap26
private theorem leaf27:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 432 16:=actualCap27
private theorem leaf28:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 448 16:=actualCap28
private theorem leaf29:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 464 16:=actualCap29
private theorem leaf30:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 480 16:=actualCap30
private theorem leaf31:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 496 8:=actualCap31
theorem all_SourceAll:Stripe (fun j=>∀n:Fin 15,physicalCap j n.val=true) 0 504:=(Stripe.join (Stripe.join (Stripe.join (Stripe.join (Stripe.join leaf0 leaf1) (Stripe.join leaf2 leaf3)) (Stripe.join (Stripe.join leaf4 leaf5) (Stripe.join leaf6 leaf7))) (Stripe.join (Stripe.join (Stripe.join leaf8 leaf9) (Stripe.join leaf10 leaf11)) (Stripe.join (Stripe.join leaf12 leaf13) (Stripe.join leaf14 leaf15)))) (Stripe.join (Stripe.join (Stripe.join (Stripe.join leaf16 leaf17) (Stripe.join leaf18 leaf19)) (Stripe.join (Stripe.join leaf20 leaf21) (Stripe.join leaf22 leaf23))) (Stripe.join (Stripe.join (Stripe.join leaf24 leaf25) (Stripe.join leaf26 leaf27)) (Stripe.join (Stripe.join leaf28 leaf29) (Stripe.join leaf30 leaf31)))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
