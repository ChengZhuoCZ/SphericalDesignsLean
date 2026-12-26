import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows244 : Fast.Chunk cfg 244 5 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows249 : Fast.Chunk cfg 249 5 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=2) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 5 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
