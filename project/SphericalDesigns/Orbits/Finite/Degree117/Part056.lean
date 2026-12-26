import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows168 : Fast.Chunk cfg 168 1 :=
  Fast.Band.valid (r:=2) (k:=106) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 1 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=2) (by decide +kernel)
theorem rows170 : Fast.Chunk cfg 170 1 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
