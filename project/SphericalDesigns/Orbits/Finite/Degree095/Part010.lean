import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows173 : Fast.Chunk cfg 173 6 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=2) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 6 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)
theorem rows185 : Fast.Chunk cfg 185 6 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
