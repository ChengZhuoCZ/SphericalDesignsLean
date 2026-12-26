import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S094_0_00
import SphericalDesigns.Box954.Near.S094_0_01
import SphericalDesigns.Box954.Near.S094_0_02
import SphericalDesigns.Box954.Near.S094_0_03
import SphericalDesigns.Box954.Near.S094_0_04
import SphericalDesigns.Box954.Near.S094_0_05
import SphericalDesigns.Box954.Near.S094_0_06
import SphericalDesigns.Box954.Near.S094_0_07
import SphericalDesigns.Box954.Near.S094_0_08
import SphericalDesigns.Box954.Near.S094_0_09
import SphericalDesigns.Box954.Near.S094_0_10
import SphericalDesigns.Box954.Near.S094_0_11
import SphericalDesigns.Box954.Near.S094_0_12
import SphericalDesigns.Box954.Near.S094_0_13
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 94 z94 false j v940=true) 0 12:=piece94_0_0
private theorem batch1:Stripe (fun j=>part 94 z94 false j v940=true) 12 12:=piece94_0_1
private theorem batch2:Stripe (fun j=>part 94 z94 false j v940=true) 24 12:=piece94_0_2
private theorem batch3:Stripe (fun j=>part 94 z94 false j v940=true) 36 12:=piece94_0_3
private theorem batch4:Stripe (fun j=>part 94 z94 false j v940=true) 48 12:=piece94_0_4
private theorem batch5:Stripe (fun j=>part 94 z94 false j v940=true) 60 12:=piece94_0_5
private theorem batch6:Stripe (fun j=>part 94 z94 false j v940=true) 72 12:=piece94_0_6
private theorem batch7:Stripe (fun j=>part 94 z94 false j v940=true) 84 12:=piece94_0_7
private theorem batch8:Stripe (fun j=>part 94 z94 false j v940=true) 96 12:=piece94_0_8
private theorem batch9:Stripe (fun j=>part 94 z94 false j v940=true) 108 12:=piece94_0_9
private theorem batch10:Stripe (fun j=>part 94 z94 false j v940=true) 120 12:=piece94_0_10
private theorem batch11:Stripe (fun j=>part 94 z94 false j v940=true) 132 12:=piece94_0_11
private theorem batch12:Stripe (fun j=>part 94 z94 false j v940=true) 144 12:=piece94_0_12
private theorem batch13:Stripe (fun j=>part 94 z94 false j v940=true) 156 6:=piece94_0_13
private theorem all_steps:Stripe (fun j=>part 94 z94 false j v940=true) 0 162:=(Stripe.join (Stripe.join (Stripe.join batch0 (Stripe.join batch1 batch2)) (Stripe.join (Stripe.join batch3 batch4) (Stripe.join batch5 batch6))) (Stripe.join (Stripe.join batch7 (Stripe.join batch8 batch9)) (Stripe.join (Stripe.join batch10 batch11) (Stripe.join batch12 batch13))))
theorem guard_94(s:Bool):guardedWith 94 (closeLow (if 94<58 then 0 else 1) (94%58) muls[94]! z94 s) s=true:=by
 have base:fromLow (lowAt v940 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 162,part 94 z94 s i.val v940=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 94 z94 true i.val v940=part 94 z94 false i.val v940:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 94 z94 s v940 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
