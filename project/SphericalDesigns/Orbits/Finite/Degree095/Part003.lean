import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows53 : Fast.Chunk cfg 53 6 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)
theorem rows59 : Fast.Chunk cfg 59 6 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 6 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
