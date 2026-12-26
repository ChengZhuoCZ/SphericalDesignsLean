import SphericalDesigns.LatitudeDC.V125G0
import SphericalDesigns.LatitudeDC.V125G1
import SphericalDesigns.LatitudeDC.V125G2
import SphericalDesigns.LatitudeDC.V125G3
import SphericalDesigns.LatitudeDC.V125G4
import SphericalDesigns.LatitudeDC.V125G5
import SphericalDesigns.LatitudeDC.V125G6
import SphericalDesigns.LatitudeDC.V125G7
namespace SphericalDesigns.Construction.BoxFFT.DC
open Complex Real SphereCert.Support Latitude.Kernel
def bound125:Box:=⟨⟨294490726,310490726⟩,⟨-8000000,8000000⟩⟩
theorem actual125:Holds B bound125
 (Operator.sample (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) 1024 (125:ℤ)) :=by
 have P (b:Fin 32) : covers (chunk 125 b) (vb125 b) :=by
  fin_cases b
  · exact piece125_0
  · exact piece125_1
  · exact piece125_2
  · exact piece125_3
  · exact piece125_4
  · exact piece125_5
  · exact piece125_6
  · exact piece125_7
  · exact piece125_8
  · exact piece125_9
  · exact piece125_10
  · exact piece125_11
  · exact piece125_12
  · exact piece125_13
  · exact piece125_14
  · exact piece125_15
  · exact piece125_16
  · exact piece125_17
  · exact piece125_18
  · exact piece125_19
  · exact piece125_20
  · exact piece125_21
  · exact piece125_22
  · exact piece125_23
  · exact piece125_24
  · exact piece125_25
  · exact piece125_26
  · exact piece125_27
  · exact piece125_28
  · exact piece125_29
  · exact piece125_30
  · exact piece125_31
 exact widen (by decide +kernel : covers (normOut (sumBoxes vb125 32) 1024) bound125) (collect 125 vb125 (fun b h=>P ⟨b,h⟩))
end SphericalDesigns.Construction.BoxFFT.DC
