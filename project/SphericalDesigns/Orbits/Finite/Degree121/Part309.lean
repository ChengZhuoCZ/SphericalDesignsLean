import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows927 : Fast.Chunk cfg 927 1 :=
  Fast.Band.valid (r:=25) (k:=6) (s:=2) (by decide +kernel)
theorem rows928 : Fast.Chunk cfg 928 1 :=
  Fast.Band.valid (r:=25) (k:=8) (s:=2) (by decide +kernel)
theorem rows929 : Fast.Chunk cfg 929 1 :=
  Fast.Band.valid (r:=25) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
