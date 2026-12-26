import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 1 :=
  Fast.Band.valid (r:=2) (k:=58) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 1 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 1 :=
  Fast.Band.valid (r:=2) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
