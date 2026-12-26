import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows211 : Fast.Chunk cfg 211 3 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 3 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
