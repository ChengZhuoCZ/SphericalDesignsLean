import SphericalDesigns.LatitudeDC.V0G0
import SphericalDesigns.LatitudeDC.V0G1
import SphericalDesigns.LatitudeDC.V0G2
import SphericalDesigns.LatitudeDC.V0G3
import SphericalDesigns.LatitudeDC.V0G4
import SphericalDesigns.LatitudeDC.V0G5
import SphericalDesigns.LatitudeDC.V0G6
import SphericalDesigns.LatitudeDC.V0G7
namespace SphericalDesigns.Construction.BoxFFT.DC
open Complex Real SphereCert.Support Latitude.Kernel
def bound0:Box:=⟨⟨-41385084686812533248,-41385084686796533248⟩,⟨-8000000,8000000⟩⟩
theorem actual0:Holds B bound0
 (Operator.sample (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) 1024 (0:ℤ)) :=by
 have P (b:Fin 32) : covers (chunk 0 b) (vb0 b) :=by
  fin_cases b
  · exact piece0_0
  · exact piece0_1
  · exact piece0_2
  · exact piece0_3
  · exact piece0_4
  · exact piece0_5
  · exact piece0_6
  · exact piece0_7
  · exact piece0_8
  · exact piece0_9
  · exact piece0_10
  · exact piece0_11
  · exact piece0_12
  · exact piece0_13
  · exact piece0_14
  · exact piece0_15
  · exact piece0_16
  · exact piece0_17
  · exact piece0_18
  · exact piece0_19
  · exact piece0_20
  · exact piece0_21
  · exact piece0_22
  · exact piece0_23
  · exact piece0_24
  · exact piece0_25
  · exact piece0_26
  · exact piece0_27
  · exact piece0_28
  · exact piece0_29
  · exact piece0_30
  · exact piece0_31
 exact widen (by decide +kernel : covers (normOut (sumBoxes vb0 32) 1024) bound0) (collect 0 vb0 (fun b h=>P ⟨b,h⟩))
end SphericalDesigns.Construction.BoxFFT.DC
