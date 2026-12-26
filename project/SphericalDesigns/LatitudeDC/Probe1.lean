import SphericalDesigns.LatitudeDC.V1G0
import SphericalDesigns.LatitudeDC.V1G1
import SphericalDesigns.LatitudeDC.V1G2
import SphericalDesigns.LatitudeDC.V1G3
import SphericalDesigns.LatitudeDC.V1G4
import SphericalDesigns.LatitudeDC.V1G5
import SphericalDesigns.LatitudeDC.V1G6
import SphericalDesigns.LatitudeDC.V1G7
namespace SphericalDesigns.Construction.BoxFFT.DC
open Complex Real SphereCert.Support Latitude.Kernel
def bound1:Box:=⟨⟨-4145128246064557568,-4145128246048557568⟩,⟨-8000000,8000000⟩⟩
theorem actual1:Holds B bound1
 (Operator.sample (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) 1024 (1:ℤ)) :=by
 have P (b:Fin 32) : covers (chunk 1 b) (vb1 b) :=by
  fin_cases b
  · exact piece1_0
  · exact piece1_1
  · exact piece1_2
  · exact piece1_3
  · exact piece1_4
  · exact piece1_5
  · exact piece1_6
  · exact piece1_7
  · exact piece1_8
  · exact piece1_9
  · exact piece1_10
  · exact piece1_11
  · exact piece1_12
  · exact piece1_13
  · exact piece1_14
  · exact piece1_15
  · exact piece1_16
  · exact piece1_17
  · exact piece1_18
  · exact piece1_19
  · exact piece1_20
  · exact piece1_21
  · exact piece1_22
  · exact piece1_23
  · exact piece1_24
  · exact piece1_25
  · exact piece1_26
  · exact piece1_27
  · exact piece1_28
  · exact piece1_29
  · exact piece1_30
  · exact piece1_31
 exact widen (by decide +kernel : covers (normOut (sumBoxes vb1 32) 1024) bound1) (collect 1 vb1 (fun b h=>P ⟨b,h⟩))
end SphericalDesigns.Construction.BoxFFT.DC
