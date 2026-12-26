import SphericalDesigns.LatitudeDC.V125
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 100000
lemma piece125_0:covers (chunk 125 0) (vb125 0):=by decide +kernel
lemma piece125_1:covers (chunk 125 1) (vb125 1):=by decide +kernel
lemma piece125_2:covers (chunk 125 2) (vb125 2):=by decide +kernel
lemma piece125_3:covers (chunk 125 3) (vb125 3):=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
