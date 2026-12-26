import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S050_0_00
import SphericalDesigns.Box954.Near.S050_0_01
import SphericalDesigns.Box954.Near.S050_0_02
import SphericalDesigns.Box954.Near.S050_0_03
import SphericalDesigns.Box954.Near.S050_0_04
import SphericalDesigns.Box954.Near.S050_0_05
import SphericalDesigns.Box954.Near.S050_0_06
import SphericalDesigns.Box954.Near.S050_0_07
import SphericalDesigns.Box954.Near.S050_0_08
import SphericalDesigns.Box954.Near.S050_0_09
import SphericalDesigns.Box954.Near.S050_0_10
import SphericalDesigns.Box954.Near.S050_0_11
import SphericalDesigns.Box954.Near.S050_0_12
import SphericalDesigns.Box954.Near.S050_0_13
import SphericalDesigns.Box954.Near.S050_0_14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 50 z50 false j v500=true) 0 12:=piece50_0_0
private theorem batch1:Stripe (fun j=>part 50 z50 false j v500=true) 12 12:=piece50_0_1
private theorem batch2:Stripe (fun j=>part 50 z50 false j v500=true) 24 12:=piece50_0_2
private theorem batch3:Stripe (fun j=>part 50 z50 false j v500=true) 36 12:=piece50_0_3
private theorem batch4:Stripe (fun j=>part 50 z50 false j v500=true) 48 12:=piece50_0_4
private theorem batch5:Stripe (fun j=>part 50 z50 false j v500=true) 60 12:=piece50_0_5
private theorem batch6:Stripe (fun j=>part 50 z50 false j v500=true) 72 12:=piece50_0_6
private theorem batch7:Stripe (fun j=>part 50 z50 false j v500=true) 84 12:=piece50_0_7
private theorem batch8:Stripe (fun j=>part 50 z50 false j v500=true) 96 12:=piece50_0_8
private theorem batch9:Stripe (fun j=>part 50 z50 false j v500=true) 108 12:=piece50_0_9
private theorem batch10:Stripe (fun j=>part 50 z50 false j v500=true) 120 12:=piece50_0_10
private theorem batch11:Stripe (fun j=>part 50 z50 false j v500=true) 132 12:=piece50_0_11
private theorem batch12:Stripe (fun j=>part 50 z50 false j v500=true) 144 12:=piece50_0_12
private theorem batch13:Stripe (fun j=>part 50 z50 false j v500=true) 156 12:=piece50_0_13
private theorem batch14:Stripe (fun j=>part 50 z50 false j v500=true) 168 8:=piece50_0_14
private theorem all_steps:Stripe (fun j=>part 50 z50 false j v500=true) 0 176:=(Stripe.join (Stripe.join (Stripe.join batch0 (Stripe.join batch1 batch2)) (Stripe.join (Stripe.join batch3 batch4) (Stripe.join batch5 batch6))) (Stripe.join (Stripe.join (Stripe.join batch7 batch8) (Stripe.join batch9 batch10)) (Stripe.join (Stripe.join batch11 batch12) (Stripe.join batch13 batch14))))
theorem guard_50(s:Bool):guardedWith 50 (closeLow (if 50<58 then 0 else 1) (50%58) muls[50]! z50 s) s=true:=by
 have base:fromLow (lowAt v500 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 176,part 50 z50 s i.val v500=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 50 z50 true i.val v500=part 50 z50 false i.val v500:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 50 z50 s v500 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
