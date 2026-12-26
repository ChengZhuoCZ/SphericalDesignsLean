import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows269 : Fast.Chunk cfg 269 5 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)
theorem rows274 : Fast.Chunk cfg 274 5 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows279 : Fast.Chunk cfg 279 5 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
