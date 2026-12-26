import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows207 : Fast.Chunk cfg 207 4 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 4 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)
theorem rows215 : Fast.Chunk cfg 215 4 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
