import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S055_0_00
import SphericalDesigns.Box954.Near.S055_0_01
import SphericalDesigns.Box954.Near.S055_0_02
import SphericalDesigns.Box954.Near.S055_0_03
import SphericalDesigns.Box954.Near.S055_0_04
import SphericalDesigns.Box954.Near.S055_0_05
import SphericalDesigns.Box954.Near.S055_0_06
import SphericalDesigns.Box954.Near.S055_0_07
import SphericalDesigns.Box954.Near.S055_0_08
import SphericalDesigns.Box954.Near.S055_0_09
import SphericalDesigns.Box954.Near.S055_0_10
import SphericalDesigns.Box954.Near.S055_0_11
import SphericalDesigns.Box954.Near.S055_0_12
import SphericalDesigns.Box954.Near.S055_0_13
import SphericalDesigns.Box954.Near.S055_0_14
import SphericalDesigns.Box954.Near.S055_0_15
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 55 z55 false j v550=true) 0 12:=piece55_0_0
private theorem batch1:Stripe (fun j=>part 55 z55 false j v550=true) 12 12:=piece55_0_1
private theorem batch2:Stripe (fun j=>part 55 z55 false j v550=true) 24 12:=piece55_0_2
private theorem batch3:Stripe (fun j=>part 55 z55 false j v550=true) 36 12:=piece55_0_3
private theorem batch4:Stripe (fun j=>part 55 z55 false j v550=true) 48 12:=piece55_0_4
private theorem batch5:Stripe (fun j=>part 55 z55 false j v550=true) 60 12:=piece55_0_5
private theorem batch6:Stripe (fun j=>part 55 z55 false j v550=true) 72 12:=piece55_0_6
private theorem batch7:Stripe (fun j=>part 55 z55 false j v550=true) 84 12:=piece55_0_7
private theorem batch8:Stripe (fun j=>part 55 z55 false j v550=true) 96 12:=piece55_0_8
private theorem batch9:Stripe (fun j=>part 55 z55 false j v550=true) 108 12:=piece55_0_9
private theorem batch10:Stripe (fun j=>part 55 z55 false j v550=true) 120 12:=piece55_0_10
private theorem batch11:Stripe (fun j=>part 55 z55 false j v550=true) 132 12:=piece55_0_11
private theorem batch12:Stripe (fun j=>part 55 z55 false j v550=true) 144 12:=piece55_0_12
private theorem batch13:Stripe (fun j=>part 55 z55 false j v550=true) 156 12:=piece55_0_13
private theorem batch14:Stripe (fun j=>part 55 z55 false j v550=true) 168 12:=piece55_0_14
private theorem batch15:Stripe (fun j=>part 55 z55 false j v550=true) 180 1:=piece55_0_15
private theorem all_steps:Stripe (fun j=>part 55 z55 false j v550=true) 0 181:=(Stripe.join (Stripe.join (Stripe.join (Stripe.join batch0 batch1) (Stripe.join batch2 batch3)) (Stripe.join (Stripe.join batch4 batch5) (Stripe.join batch6 batch7))) (Stripe.join (Stripe.join (Stripe.join batch8 batch9) (Stripe.join batch10 batch11)) (Stripe.join (Stripe.join batch12 batch13) (Stripe.join batch14 batch15))))
theorem guard_55(s:Bool):guardedWith 55 (closeLow (if 55<58 then 0 else 1) (55%58) muls[55]! z55 s) s=true:=by
 have base:fromLow (lowAt v550 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 181,part 55 z55 s i.val v550=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 55 z55 true i.val v550=part 55 z55 false i.val v550:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 55 z55 s v550 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
