import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows213 : Fast.Chunk cfg 213 1 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=2) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 1 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)
theorem rows215 : Fast.Chunk cfg 215 1 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
