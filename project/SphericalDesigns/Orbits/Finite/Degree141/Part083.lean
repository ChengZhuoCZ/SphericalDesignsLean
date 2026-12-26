import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows249 : Fast.Chunk cfg 249 1 :=
  Fast.Band.valid (r:=3) (k:=86) (s:=2) (by decide +kernel)
theorem rows250 : Fast.Chunk cfg 250 1 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=2) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 1 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
