import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows503 : Fast.Chunk cfg 503 3 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=2) (by decide +kernel)
theorem rows506 : Fast.Chunk cfg 506 3 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows509 : Fast.Chunk cfg 509 3 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
