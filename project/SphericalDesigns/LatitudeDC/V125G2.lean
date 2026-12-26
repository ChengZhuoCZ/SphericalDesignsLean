import SphericalDesigns.LatitudeDC.V125
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 100000
lemma piece125_8:covers (chunk 125 8) (vb125 8):=by decide +kernel
lemma piece125_9:covers (chunk 125 9) (vb125 9):=by decide +kernel
lemma piece125_10:covers (chunk 125 10) (vb125 10):=by decide +kernel
lemma piece125_11:covers (chunk 125 11) (vb125 11):=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
