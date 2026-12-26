import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S064_0_00
import SphericalDesigns.Box954.Near.S064_0_01
import SphericalDesigns.Box954.Near.S064_0_02
import SphericalDesigns.Box954.Near.S064_0_03
import SphericalDesigns.Box954.Near.S064_0_04
import SphericalDesigns.Box954.Near.S064_0_05
import SphericalDesigns.Box954.Near.S064_0_06
import SphericalDesigns.Box954.Near.S064_0_07
import SphericalDesigns.Box954.Near.S064_0_08
import SphericalDesigns.Box954.Near.S064_0_09
import SphericalDesigns.Box954.Near.S064_0_10
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 64 z64 false j v640=true) 0 12:=piece64_0_0
private theorem batch1:Stripe (fun j=>part 64 z64 false j v640=true) 12 12:=piece64_0_1
private theorem batch2:Stripe (fun j=>part 64 z64 false j v640=true) 24 12:=piece64_0_2
private theorem batch3:Stripe (fun j=>part 64 z64 false j v640=true) 36 12:=piece64_0_3
private theorem batch4:Stripe (fun j=>part 64 z64 false j v640=true) 48 12:=piece64_0_4
private theorem batch5:Stripe (fun j=>part 64 z64 false j v640=true) 60 12:=piece64_0_5
private theorem batch6:Stripe (fun j=>part 64 z64 false j v640=true) 72 12:=piece64_0_6
private theorem batch7:Stripe (fun j=>part 64 z64 false j v640=true) 84 12:=piece64_0_7
private theorem batch8:Stripe (fun j=>part 64 z64 false j v640=true) 96 12:=piece64_0_8
private theorem batch9:Stripe (fun j=>part 64 z64 false j v640=true) 108 12:=piece64_0_9
private theorem batch10:Stripe (fun j=>part 64 z64 false j v640=true) 120 12:=piece64_0_10
private theorem all_steps:Stripe (fun j=>part 64 z64 false j v640=true) 0 132:=(Stripe.join (Stripe.join (Stripe.join batch0 batch1) (Stripe.join batch2 (Stripe.join batch3 batch4))) (Stripe.join (Stripe.join batch5 (Stripe.join batch6 batch7)) (Stripe.join batch8 (Stripe.join batch9 batch10))))
theorem guard_64(s:Bool):guardedWith 64 (closeLow (if 64<58 then 0 else 1) (64%58) muls[64]! z64 s) s=true:=by
 have base:fromLow (lowAt v640 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 132,part 64 z64 s i.val v640=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 64 z64 true i.val v640=part 64 z64 false i.val v640:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 64 z64 s v640 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
