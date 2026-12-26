import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows169 : Fast.Chunk cfg 169 5 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows174 : Fast.Chunk cfg 174 5 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=2) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 5 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
