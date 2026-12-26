import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows173 : Fast.Chunk cfg 173 5 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)
theorem rows178 : Fast.Chunk cfg 178 5 :=
  Fast.Band.valid (r:=3) (k:=70) (s:=2) (by decide +kernel)
theorem rows183 : Fast.Chunk cfg 183 5 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
