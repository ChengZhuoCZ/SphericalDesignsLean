import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows437 : Fast.Chunk cfg 437 3 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)
theorem rows440 : Fast.Chunk cfg 440 3 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 3 :=
  Fast.Band.valid (r:=5) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
