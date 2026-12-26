import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows263 : Fast.Chunk cfg 263 3 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows266 : Fast.Chunk cfg 266 3 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
