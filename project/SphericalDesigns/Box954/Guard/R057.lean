import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S057_0_00
import SphericalDesigns.Box954.Near.S057_0_01
import SphericalDesigns.Box954.Near.S057_0_02
import SphericalDesigns.Box954.Near.S057_0_03
import SphericalDesigns.Box954.Near.S057_0_04
import SphericalDesigns.Box954.Near.S057_0_05
import SphericalDesigns.Box954.Near.S057_0_06
import SphericalDesigns.Box954.Near.S057_0_07
import SphericalDesigns.Box954.Near.S057_0_08
import SphericalDesigns.Box954.Near.S057_0_09
import SphericalDesigns.Box954.Near.S057_0_10
import SphericalDesigns.Box954.Near.S057_0_11
import SphericalDesigns.Box954.Near.S057_0_12
import SphericalDesigns.Box954.Near.S057_0_13
import SphericalDesigns.Box954.Near.S057_0_14
import SphericalDesigns.Box954.Near.S057_0_15
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 57 z57 false j v570=true) 0 12:=piece57_0_0
private theorem batch1:Stripe (fun j=>part 57 z57 false j v570=true) 12 12:=piece57_0_1
private theorem batch2:Stripe (fun j=>part 57 z57 false j v570=true) 24 12:=piece57_0_2
private theorem batch3:Stripe (fun j=>part 57 z57 false j v570=true) 36 12:=piece57_0_3
private theorem batch4:Stripe (fun j=>part 57 z57 false j v570=true) 48 12:=piece57_0_4
private theorem batch5:Stripe (fun j=>part 57 z57 false j v570=true) 60 12:=piece57_0_5
private theorem batch6:Stripe (fun j=>part 57 z57 false j v570=true) 72 12:=piece57_0_6
private theorem batch7:Stripe (fun j=>part 57 z57 false j v570=true) 84 12:=piece57_0_7
private theorem batch8:Stripe (fun j=>part 57 z57 false j v570=true) 96 12:=piece57_0_8
private theorem batch9:Stripe (fun j=>part 57 z57 false j v570=true) 108 12:=piece57_0_9
private theorem batch10:Stripe (fun j=>part 57 z57 false j v570=true) 120 12:=piece57_0_10
private theorem batch11:Stripe (fun j=>part 57 z57 false j v570=true) 132 12:=piece57_0_11
private theorem batch12:Stripe (fun j=>part 57 z57 false j v570=true) 144 12:=piece57_0_12
private theorem batch13:Stripe (fun j=>part 57 z57 false j v570=true) 156 12:=piece57_0_13
private theorem batch14:Stripe (fun j=>part 57 z57 false j v570=true) 168 12:=piece57_0_14
private theorem batch15:Stripe (fun j=>part 57 z57 false j v570=true) 180 3:=piece57_0_15
private theorem all_steps:Stripe (fun j=>part 57 z57 false j v570=true) 0 183:=(Stripe.join (Stripe.join (Stripe.join (Stripe.join batch0 batch1) (Stripe.join batch2 batch3)) (Stripe.join (Stripe.join batch4 batch5) (Stripe.join batch6 batch7))) (Stripe.join (Stripe.join (Stripe.join batch8 batch9) (Stripe.join batch10 batch11)) (Stripe.join (Stripe.join batch12 batch13) (Stripe.join batch14 batch15))))
theorem guard_57(s:Bool):guardedWith 57 (closeLow (if 57<58 then 0 else 1) (57%58) muls[57]! z57 s) s=true:=by
 have base:fromLow (lowAt v570 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 183,part 57 z57 s i.val v570=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 57 z57 true i.val v570=part 57 z57 false i.val v570:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 57 z57 s v570 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
