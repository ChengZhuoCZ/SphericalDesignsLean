import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows915 : Fast.Chunk cfg 915 1 :=
  Fast.Band.valid (r:=24) (k:=8) (s:=2) (by decide +kernel)
theorem rows916 : Fast.Chunk cfg 916 1 :=
  Fast.Band.valid (r:=24) (k:=10) (s:=2) (by decide +kernel)
theorem rows917 : Fast.Chunk cfg 917 1 :=
  Fast.Band.valid (r:=24) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
