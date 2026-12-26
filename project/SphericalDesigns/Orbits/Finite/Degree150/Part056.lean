import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 1 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 1 :=
  Fast.Band.valid (r:=1) (k:=19) (s:=1) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 1 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
