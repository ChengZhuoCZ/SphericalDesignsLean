import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows205 : Fast.Chunk cfg 205 6 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 6 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 6 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
