import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows437 : Fast.Chunk cfg 437 3 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=2) (by decide +kernel)
theorem rows440 : Fast.Chunk cfg 440 3 :=
  Fast.Band.valid (r:=12) (k:=18) (s:=2) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 3 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
