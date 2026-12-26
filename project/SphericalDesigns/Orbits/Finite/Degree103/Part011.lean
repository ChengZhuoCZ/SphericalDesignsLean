import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows158 : Fast.Chunk cfg 158 5 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=2) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 5 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows168 : Fast.Chunk cfg 168 5 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
