import SphericalDesigns.Box954.Near.Guard
import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S087_0_00
import SphericalDesigns.Box954.Near.S087_0_01
import SphericalDesigns.Box954.Near.S087_0_02
import SphericalDesigns.Box954.Near.S087_0_03
import SphericalDesigns.Box954.Near.S087_0_04
import SphericalDesigns.Box954.Near.S087_0_05
import SphericalDesigns.Box954.Near.S087_0_06
import SphericalDesigns.Box954.Near.S087_0_07
import SphericalDesigns.Box954.Near.S087_0_08
import SphericalDesigns.Box954.Near.S087_0_09
import SphericalDesigns.Box954.Near.S087_0_10
import SphericalDesigns.Box954.Near.S087_0_11
import SphericalDesigns.Box954.Near.S087_0_12
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 87 z87 false j v870=true) 0 12:=piece87_0_0
private theorem batch1:Stripe (fun j=>part 87 z87 false j v870=true) 12 12:=piece87_0_1
private theorem batch2:Stripe (fun j=>part 87 z87 false j v870=true) 24 12:=piece87_0_2
private theorem batch3:Stripe (fun j=>part 87 z87 false j v870=true) 36 12:=piece87_0_3
private theorem batch4:Stripe (fun j=>part 87 z87 false j v870=true) 48 12:=piece87_0_4
private theorem batch5:Stripe (fun j=>part 87 z87 false j v870=true) 60 12:=piece87_0_5
private theorem batch6:Stripe (fun j=>part 87 z87 false j v870=true) 72 12:=piece87_0_6
private theorem batch7:Stripe (fun j=>part 87 z87 false j v870=true) 84 12:=piece87_0_7
private theorem batch8:Stripe (fun j=>part 87 z87 false j v870=true) 96 12:=piece87_0_8
private theorem batch9:Stripe (fun j=>part 87 z87 false j v870=true) 108 12:=piece87_0_9
private theorem batch10:Stripe (fun j=>part 87 z87 false j v870=true) 120 12:=piece87_0_10
private theorem batch11:Stripe (fun j=>part 87 z87 false j v870=true) 132 12:=piece87_0_11
private theorem batch12:Stripe (fun j=>part 87 z87 false j v870=true) 144 11:=piece87_0_12
private theorem all_steps:Stripe (fun j=>part 87 z87 false j v870=true) 0 155:=(Stripe.join (Stripe.join (Stripe.join batch0 (Stripe.join batch1 batch2)) (Stripe.join batch3 (Stripe.join batch4 batch5))) (Stripe.join (Stripe.join batch6 (Stripe.join batch7 batch8)) (Stripe.join (Stripe.join batch9 batch10) (Stripe.join batch11 batch12))))
theorem guard_87(s:Bool):guardedWith 87 (closeLow (if 87<58 then 0 else 1) (87%58) muls[87]! z87 s) s=true:=by
 have base:fromLow (lowAt v870 0)=(0,0,0):=by decide +kernel
 have move:∀i:Fin 155,part 87 z87 s i.val v870=true:=by
  intro i;cases s
  · simpa only[Nat.zero_add] using all_steps i
  · have eq:part 87 z87 true i.val v870=part 87 z87 false i.val v870:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
    rw[eq];simpa only[Nat.zero_add] using all_steps i
 rw[prefix_closed 87 z87 s v870 base move];cases s <;>decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
