import SphericalDesigns.LatitudeDC.V1
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 100000
lemma piece1_0:covers (chunk 1 0) (vb1 0):=by decide +kernel
lemma piece1_1:covers (chunk 1 1) (vb1 1):=by decide +kernel
lemma piece1_2:covers (chunk 1 2) (vb1 2):=by decide +kernel
lemma piece1_3:covers (chunk 1 3) (vb1 3):=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
