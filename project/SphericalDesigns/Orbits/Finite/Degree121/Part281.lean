import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows843 : Fast.Chunk cfg 843 1 :=
  Fast.Band.valid (r:=20) (k:=8) (s:=2) (by decide +kernel)
theorem rows844 : Fast.Chunk cfg 844 1 :=
  Fast.Band.valid (r:=20) (k:=10) (s:=2) (by decide +kernel)
theorem rows845 : Fast.Chunk cfg 845 1 :=
  Fast.Band.valid (r:=20) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
