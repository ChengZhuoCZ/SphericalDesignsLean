import SphericalDesigns.LatitudeDC.V899G0
import SphericalDesigns.LatitudeDC.V899G1
import SphericalDesigns.LatitudeDC.V899G2
import SphericalDesigns.LatitudeDC.V899G3
import SphericalDesigns.LatitudeDC.V899G4
import SphericalDesigns.LatitudeDC.V899G5
import SphericalDesigns.LatitudeDC.V899G6
import SphericalDesigns.LatitudeDC.V899G7
namespace SphericalDesigns.Construction.BoxFFT.DC
open Complex Real SphereCert.Support Latitude.Kernel
def bound899:Box:=⟨⟨170467050,186467050⟩,⟨-8000000,8000000⟩⟩
theorem actual899:Holds B bound899
 (Operator.sample (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) 1024 (899:ℤ)) :=by
 have P (b:Fin 32) : covers (chunk 899 b) (vb899 b) :=by
  fin_cases b
  · exact piece899_0
  · exact piece899_1
  · exact piece899_2
  · exact piece899_3
  · exact piece899_4
  · exact piece899_5
  · exact piece899_6
  · exact piece899_7
  · exact piece899_8
  · exact piece899_9
  · exact piece899_10
  · exact piece899_11
  · exact piece899_12
  · exact piece899_13
  · exact piece899_14
  · exact piece899_15
  · exact piece899_16
  · exact piece899_17
  · exact piece899_18
  · exact piece899_19
  · exact piece899_20
  · exact piece899_21
  · exact piece899_22
  · exact piece899_23
  · exact piece899_24
  · exact piece899_25
  · exact piece899_26
  · exact piece899_27
  · exact piece899_28
  · exact piece899_29
  · exact piece899_30
  · exact piece899_31
 exact widen (by decide +kernel : covers (normOut (sumBoxes vb899 32) 1024) bound899) (collect 899 vb899 (fun b h=>P ⟨b,h⟩))
end SphericalDesigns.Construction.BoxFFT.DC
