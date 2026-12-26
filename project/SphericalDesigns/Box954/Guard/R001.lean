import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S001_0_00
import SphericalDesigns.Box954.Near.S001_0_01
import SphericalDesigns.Box954.Near.S001_0_02
import SphericalDesigns.Box954.Near.S001_0_03
import SphericalDesigns.Box954.Near.S001_0_04
import SphericalDesigns.Box954.Near.S001_0_05
import SphericalDesigns.Box954.Near.S001_0_06
import SphericalDesigns.Box954.Near.S001_0_07
import SphericalDesigns.Box954.Near.S001_0_08
import SphericalDesigns.Box954.Near.S001_0_09
import SphericalDesigns.Box954.Near.S001_0_10
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 1 z1 false j v10=true) 0 12:=piece1_0_0
private theorem batch1:Stripe (fun j=>part 1 z1 false j v10=true) 12 12:=piece1_0_1
private theorem batch2:Stripe (fun j=>part 1 z1 false j v10=true) 24 12:=piece1_0_2
private theorem batch3:Stripe (fun j=>part 1 z1 false j v10=true) 36 12:=piece1_0_3
private theorem batch4:Stripe (fun j=>part 1 z1 false j v10=true) 48 12:=piece1_0_4
private theorem batch5:Stripe (fun j=>part 1 z1 false j v10=true) 60 12:=piece1_0_5
private theorem batch6:Stripe (fun j=>part 1 z1 false j v10=true) 72 12:=piece1_0_6
private theorem batch7:Stripe (fun j=>part 1 z1 false j v10=true) 84 12:=piece1_0_7
private theorem batch8:Stripe (fun j=>part 1 z1 false j v10=true) 96 12:=piece1_0_8
private theorem batch9:Stripe (fun j=>part 1 z1 false j v10=true) 108 12:=piece1_0_9
private theorem batch10:Stripe (fun j=>part 1 z1 false j v10=true) 120 7:=piece1_0_10
private theorem all_steps:Stripe (fun j=>part 1 z1 false j v10=true) 0 127:=(Stripe.join (Stripe.join (Stripe.join batch0 batch1) (Stripe.join batch2 (Stripe.join batch3 batch4))) (Stripe.join (Stripe.join batch5 (Stripe.join batch6 batch7)) (Stripe.join batch8 (Stripe.join batch9 batch10))))
theorem guard_1(s:Bool):guardedWith 1 (closeLow (if 1<58 then 0 else 1) (1%58) muls[1]! z1 s) s=true:=by
 have base:fromLow (lowAt v10 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 127,part 1 z1 s i.val v10=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 1 z1 true i.val v10=part 1 z1 false i.val v10:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 1 z1 s v10 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
