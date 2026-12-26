import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows244 : Fast.Chunk cfg 244 5 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=2) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 2 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 5 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
