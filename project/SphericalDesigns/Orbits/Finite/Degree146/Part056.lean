import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 1 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=1) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 1 :=
  Fast.Band.valid (r:=1) (k:=23) (s:=1) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 1 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
