import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows93 : Fast.Chunk cfg 93 4 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows97 : Fast.Chunk cfg 97 4 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows101 : Fast.Chunk cfg 101 4 :=
  Fast.Band.valid (r:=1) (k:=88) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
