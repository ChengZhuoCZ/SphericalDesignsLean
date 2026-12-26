import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S058_0_00
import SphericalDesigns.Box954.Near.S058_0_01
import SphericalDesigns.Box954.Near.S058_0_02
import SphericalDesigns.Box954.Near.S058_0_03
import SphericalDesigns.Box954.Near.S058_0_04
import SphericalDesigns.Box954.Near.S058_0_05
import SphericalDesigns.Box954.Near.S058_0_06
import SphericalDesigns.Box954.Near.S058_0_07
import SphericalDesigns.Box954.Near.S058_0_08
import SphericalDesigns.Box954.Near.S058_0_09
import SphericalDesigns.Box954.Near.S058_0_10
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 58 z58 false j v580=true) 0 12:=piece58_0_0
private theorem batch1:Stripe (fun j=>part 58 z58 false j v580=true) 12 12:=piece58_0_1
private theorem batch2:Stripe (fun j=>part 58 z58 false j v580=true) 24 12:=piece58_0_2
private theorem batch3:Stripe (fun j=>part 58 z58 false j v580=true) 36 12:=piece58_0_3
private theorem batch4:Stripe (fun j=>part 58 z58 false j v580=true) 48 12:=piece58_0_4
private theorem batch5:Stripe (fun j=>part 58 z58 false j v580=true) 60 12:=piece58_0_5
private theorem batch6:Stripe (fun j=>part 58 z58 false j v580=true) 72 12:=piece58_0_6
private theorem batch7:Stripe (fun j=>part 58 z58 false j v580=true) 84 12:=piece58_0_7
private theorem batch8:Stripe (fun j=>part 58 z58 false j v580=true) 96 12:=piece58_0_8
private theorem batch9:Stripe (fun j=>part 58 z58 false j v580=true) 108 12:=piece58_0_9
private theorem batch10:Stripe (fun j=>part 58 z58 false j v580=true) 120 6:=piece58_0_10
private theorem all_steps:Stripe (fun j=>part 58 z58 false j v580=true) 0 126:=(Stripe.join (Stripe.join (Stripe.join batch0 batch1) (Stripe.join batch2 (Stripe.join batch3 batch4))) (Stripe.join (Stripe.join batch5 (Stripe.join batch6 batch7)) (Stripe.join batch8 (Stripe.join batch9 batch10))))
theorem guard_58(s:Bool):guardedWith 58 (closeLow (if 58<58 then 0 else 1) (58%58) muls[58]! z58 s) s=true:=by
 have base:fromLow (lowAt v580 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 126,part 58 z58 s i.val v580=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 58 z58 true i.val v580=part 58 z58 false i.val v580:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 58 z58 s v580 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
