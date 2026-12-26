import SphericalDesigns.Box954.Near.Symmetry
import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.Near.S027_0_00
import SphericalDesigns.Box954.Near.S027_0_01
import SphericalDesigns.Box954.Near.S027_0_02
import SphericalDesigns.Box954.Near.S027_0_03
import SphericalDesigns.Box954.Near.S027_0_04
import SphericalDesigns.Box954.Near.S027_0_05
import SphericalDesigns.Box954.Near.S027_0_06
import SphericalDesigns.Box954.Near.S027_0_07
import SphericalDesigns.Box954.Near.S027_0_08
import SphericalDesigns.Box954.Near.S027_0_09
import SphericalDesigns.Box954.Near.S027_0_10
import SphericalDesigns.Box954.Near.S027_0_11
import SphericalDesigns.Box954.Near.S027_0_12
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxHeartbeats 700000
set_option maxRecDepth 65536
private theorem batch0:Stripe (fun j=>part 27 z27 false j v270=true) 0 12:=piece27_0_0
private theorem batch1:Stripe (fun j=>part 27 z27 false j v270=true) 12 12:=piece27_0_1
private theorem batch2:Stripe (fun j=>part 27 z27 false j v270=true) 24 12:=piece27_0_2
private theorem batch3:Stripe (fun j=>part 27 z27 false j v270=true) 36 12:=piece27_0_3
private theorem batch4:Stripe (fun j=>part 27 z27 false j v270=true) 48 12:=piece27_0_4
private theorem batch5:Stripe (fun j=>part 27 z27 false j v270=true) 60 12:=piece27_0_5
private theorem batch6:Stripe (fun j=>part 27 z27 false j v270=true) 72 12:=piece27_0_6
private theorem batch7:Stripe (fun j=>part 27 z27 false j v270=true) 84 12:=piece27_0_7
private theorem batch8:Stripe (fun j=>part 27 z27 false j v270=true) 96 12:=piece27_0_8
private theorem batch9:Stripe (fun j=>part 27 z27 false j v270=true) 108 12:=piece27_0_9
private theorem batch10:Stripe (fun j=>part 27 z27 false j v270=true) 120 12:=piece27_0_10
private theorem batch11:Stripe (fun j=>part 27 z27 false j v270=true) 132 12:=piece27_0_11
private theorem batch12:Stripe (fun j=>part 27 z27 false j v270=true) 144 9:=piece27_0_12
private theorem all_steps:Stripe (fun j=>part 27 z27 false j v270=true) 0 153:=(Stripe.join (Stripe.join (Stripe.join batch0 (Stripe.join batch1 batch2)) (Stripe.join batch3 (Stripe.join batch4 batch5))) (Stripe.join (Stripe.join batch6 (Stripe.join batch7 batch8)) (Stripe.join (Stripe.join batch9 batch10) (Stripe.join batch11 batch12))))
theorem strict_27:nearOK 27 z27 false=true ∧ nearOK 27 z27 true=true:=by
 have base:fromLow (lowAt v270 0)=(0,0,0):=by decide +kernel
 have alt:nearOKwith 27 (lowAt v270 153) true=true:=by decide +kernel
 have move:∀i:Fin 153,part 27 z27 true i.val v270=true:=by
  intro i;have eq:part 27 z27 true i.val v270=part 27 z27 false i.val v270:=by unfold part;rw[sameCell _ _ _ _ (by omega : i.val<183)]
  rw[eq];simpa only[Nat.zero_add] using all_steps i
 exact ⟨complete _ _ _ _ base (fun i=>by simpa only[Nat.zero_add] using all_steps i) end27_0,complete _ _ _ _ base move alt⟩
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
