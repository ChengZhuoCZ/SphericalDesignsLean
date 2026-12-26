import SphericalDesigns.LatitudeDC.V1023G0
import SphericalDesigns.LatitudeDC.V1023G1
import SphericalDesigns.LatitudeDC.V1023G2
import SphericalDesigns.LatitudeDC.V1023G3
import SphericalDesigns.LatitudeDC.V1023G4
import SphericalDesigns.LatitudeDC.V1023G5
import SphericalDesigns.LatitudeDC.V1023G6
import SphericalDesigns.LatitudeDC.V1023G7
namespace SphericalDesigns.Construction.BoxFFT.DC
open Complex Real SphereCert.Support Latitude.Kernel
def bound1023:Box:=⟨⟨-41385084686812525056,-41385084686796525056⟩,⟨-8000000,8000000⟩⟩
theorem actual1023:Holds B bound1023
 (Operator.sample (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) 1024 (1023:ℤ)) :=by
 have P (b:Fin 32) : covers (chunk 1023 b) (vb1023 b) :=by
  fin_cases b
  · exact piece1023_0
  · exact piece1023_1
  · exact piece1023_2
  · exact piece1023_3
  · exact piece1023_4
  · exact piece1023_5
  · exact piece1023_6
  · exact piece1023_7
  · exact piece1023_8
  · exact piece1023_9
  · exact piece1023_10
  · exact piece1023_11
  · exact piece1023_12
  · exact piece1023_13
  · exact piece1023_14
  · exact piece1023_15
  · exact piece1023_16
  · exact piece1023_17
  · exact piece1023_18
  · exact piece1023_19
  · exact piece1023_20
  · exact piece1023_21
  · exact piece1023_22
  · exact piece1023_23
  · exact piece1023_24
  · exact piece1023_25
  · exact piece1023_26
  · exact piece1023_27
  · exact piece1023_28
  · exact piece1023_29
  · exact piece1023_30
  · exact piece1023_31
 exact widen (by decide +kernel : covers (normOut (sumBoxes vb1023 32) 1024) bound1023) (collect 1023 vb1023 (fun b h=>P ⟨b,h⟩))
end SphericalDesigns.Construction.BoxFFT.DC
