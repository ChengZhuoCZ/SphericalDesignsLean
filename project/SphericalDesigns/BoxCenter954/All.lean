import SphericalDesigns.BoxCenter954.S00
import SphericalDesigns.BoxCenter954.S01
import SphericalDesigns.BoxCenter954.S02
import SphericalDesigns.BoxCenter954.S03
import SphericalDesigns.BoxCenter954.S04
import SphericalDesigns.BoxCenter954.S05
import SphericalDesigns.BoxCenter954.S06
import SphericalDesigns.BoxCenter954.S07
import SphericalDesigns.BoxCenter954.S08
import SphericalDesigns.BoxCenter954.S09
import SphericalDesigns.BoxCenter954.S10
import SphericalDesigns.BoxCenter954.S11
import SphericalDesigns.BoxCenter954.S12
import SphericalDesigns.BoxCenter954.S13
import SphericalDesigns.BoxCenter954.S14
import SphericalDesigns.BoxCenter954.S15
import SphericalDesigns.BoxCenter954.D00
import SphericalDesigns.BoxCenter954.D01
import SphericalDesigns.BoxCenter954.D02
import SphericalDesigns.BoxCenter954.D03
import SphericalDesigns.BoxCenter954.D04
import SphericalDesigns.BoxCenter954.D05
import SphericalDesigns.BoxCenter954.D06
import SphericalDesigns.BoxCenter954.D07
import SphericalDesigns.BoxCenter954.D08
import SphericalDesigns.BoxCenter954.D09
import SphericalDesigns.BoxCenter954.D10
import SphericalDesigns.BoxCenter954.D11
import SphericalDesigns.BoxCenter954.D12
import SphericalDesigns.BoxCenter954.D13
import SphericalDesigns.BoxCenter954.D14
import SphericalDesigns.BoxCenter954.D15
import SphericalDesigns.Box954.Stripes
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private theorem wholeCenters_0:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 0 32:=physicalWord0
private theorem wholeCenters_1:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 32 32:=physicalWord1
private theorem wholeCenters_2:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 64 32:=physicalWord2
private theorem wholeCenters_3:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 96 32:=physicalWord3
private theorem wholeCenters_4:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 128 32:=physicalWord4
private theorem wholeCenters_5:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 160 32:=physicalWord5
private theorem wholeCenters_6:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 192 32:=physicalWord6
private theorem wholeCenters_7:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 224 32:=physicalWord7
private theorem wholeCenters_8:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 256 32:=physicalWord8
private theorem wholeCenters_9:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 288 32:=physicalWord9
private theorem wholeCenters_10:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 320 32:=physicalWord10
private theorem wholeCenters_11:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 352 32:=physicalWord11
private theorem wholeCenters_12:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 384 32:=physicalWord12
private theorem wholeCenters_13:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 416 32:=physicalWord13
private theorem wholeCenters_14:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 448 32:=physicalWord14
private theorem wholeCenters_15:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 480 24:=physicalWord15
theorem wholeCenters:Stripe (fun j=>∀c:Fin 2,bind_i c.val j=true) 0 504:=(Stripe.join (Stripe.join (Stripe.join (Stripe.join wholeCenters_0 wholeCenters_1) (Stripe.join wholeCenters_2 wholeCenters_3)) (Stripe.join (Stripe.join wholeCenters_4 wholeCenters_5) (Stripe.join wholeCenters_6 wholeCenters_7))) (Stripe.join (Stripe.join (Stripe.join wholeCenters_8 wholeCenters_9) (Stripe.join wholeCenters_10 wholeCenters_11)) (Stripe.join (Stripe.join wholeCenters_12 wholeCenters_13) (Stripe.join wholeCenters_14 wholeCenters_15))))
private theorem wholeK_0:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 0 32:=kernelDict0
private theorem wholeK_1:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 32 32:=kernelDict1
private theorem wholeK_2:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 64 32:=kernelDict2
private theorem wholeK_3:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 96 32:=kernelDict3
private theorem wholeK_4:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 128 32:=kernelDict4
private theorem wholeK_5:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 160 32:=kernelDict5
private theorem wholeK_6:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 192 32:=kernelDict6
private theorem wholeK_7:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 224 32:=kernelDict7
private theorem wholeK_8:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 256 32:=kernelDict8
private theorem wholeK_9:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 288 32:=kernelDict9
private theorem wholeK_10:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 320 32:=kernelDict10
private theorem wholeK_11:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 352 32:=kernelDict11
private theorem wholeK_12:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 384 32:=kernelDict12
private theorem wholeK_13:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 416 32:=kernelDict13
private theorem wholeK_14:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 448 32:=kernelDict14
private theorem wholeK_15:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 480 25:=kernelDict15
theorem wholeK:Stripe (fun i=>∀h:Fin 3,valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50) 0 505:=(Stripe.join (Stripe.join (Stripe.join (Stripe.join wholeK_0 wholeK_1) (Stripe.join wholeK_2 wholeK_3)) (Stripe.join (Stripe.join wholeK_4 wholeK_5) (Stripe.join wholeK_6 wholeK_7))) (Stripe.join (Stripe.join (Stripe.join wholeK_8 wholeK_9) (Stripe.join wholeK_10 wholeK_11)) (Stripe.join (Stripe.join wholeK_12 wholeK_13) (Stripe.join wholeK_14 wholeK_15))))
private theorem wholeV_0:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 0 32:=vectorDict0
private theorem wholeV_1:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 32 32:=vectorDict1
private theorem wholeV_2:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 64 32:=vectorDict2
private theorem wholeV_3:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 96 32:=vectorDict3
private theorem wholeV_4:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 128 32:=vectorDict4
private theorem wholeV_5:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 160 32:=vectorDict5
private theorem wholeV_6:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 192 32:=vectorDict6
private theorem wholeV_7:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 224 32:=vectorDict7
private theorem wholeV_8:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 256 32:=vectorDict8
private theorem wholeV_9:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 288 32:=vectorDict9
private theorem wholeV_10:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 320 32:=vectorDict10
private theorem wholeV_11:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 352 32:=vectorDict11
private theorem wholeV_12:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 384 32:=vectorDict12
private theorem wholeV_13:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 416 32:=vectorDict13
private theorem wholeV_14:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 448 32:=vectorDict14
private theorem wholeV_15:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 480 25:=vectorDict15
theorem wholeV:Stripe (fun i=>∀h:Fin 3,∀c:Fin 2,valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50) 0 505:=(Stripe.join (Stripe.join (Stripe.join (Stripe.join wholeV_0 wholeV_1) (Stripe.join wholeV_2 wholeV_3)) (Stripe.join (Stripe.join wholeV_4 wholeV_5) (Stripe.join wholeV_6 wholeV_7))) (Stripe.join (Stripe.join (Stripe.join wholeV_8 wholeV_9) (Stripe.join wholeV_10 wholeV_11)) (Stripe.join (Stripe.join wholeV_12 wholeV_13) (Stripe.join wholeV_14 wholeV_15))))
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
