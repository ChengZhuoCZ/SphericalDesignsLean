import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows239 : Fast.Chunk cfg 239 5 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=2) (by decide +kernel)
theorem rows244 : Fast.Chunk cfg 244 5 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 5 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
