import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows129 : Fast.Chunk cfg 129 5 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 5 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=2) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 4 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
