import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows227 : Fast.Chunk cfg 227 2 :=
  Fast.Band.valid (r:=2) (k:=22) (s:=1) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 2 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)
theorem rows231 : Fast.Chunk cfg 231 2 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
