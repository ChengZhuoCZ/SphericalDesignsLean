import SphericalDesigns.LatitudeDC.V1023
namespace SphericalDesigns.Construction.BoxFFT.DC
set_option maxHeartbeats 0
set_option maxRecDepth 100000
lemma piece1023_0:covers (chunk 1023 0) (vb1023 0):=by decide +kernel
lemma piece1023_1:covers (chunk 1023 1) (vb1023 1):=by decide +kernel
lemma piece1023_2:covers (chunk 1023 2) (vb1023 2):=by decide +kernel
lemma piece1023_3:covers (chunk 1023 3) (vb1023 3):=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.DC
