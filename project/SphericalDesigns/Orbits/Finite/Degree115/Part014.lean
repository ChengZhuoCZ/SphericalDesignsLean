import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows161 : Fast.Chunk cfg 161 4 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows165 : Fast.Chunk cfg 165 4 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 4 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
