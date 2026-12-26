import SphericalDesigns.LatitudeDC.V1
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 100000
lemma piece1_4:covers (chunk 1 4) (vb1 4):=by decide +kernel
lemma piece1_5:covers (chunk 1 5) (vb1 5):=by decide +kernel
lemma piece1_6:covers (chunk 1 6) (vb1 6):=by decide +kernel
lemma piece1_7:covers (chunk 1 7) (vb1 7):=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
