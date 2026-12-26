import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows173 : Fast.Chunk cfg 173 4 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows177 : Fast.Chunk cfg 177 4 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 4 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
