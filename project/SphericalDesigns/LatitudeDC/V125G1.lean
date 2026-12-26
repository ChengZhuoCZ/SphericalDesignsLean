import SphericalDesigns.LatitudeDC.V125
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 100000
lemma piece125_4:covers (chunk 125 4) (vb125 4):=by decide +kernel
lemma piece125_5:covers (chunk 125 5) (vb125 5):=by decide +kernel
lemma piece125_6:covers (chunk 125 6) (vb125 6):=by decide +kernel
lemma piece125_7:covers (chunk 125 7) (vb125 7):=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
