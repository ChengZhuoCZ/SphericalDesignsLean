import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows861 : Fast.Chunk cfg 861 1 :=
  Fast.Band.valid (r:=21) (k:=2) (s:=2) (by decide +kernel)
theorem rows862 : Fast.Chunk cfg 862 1 :=
  Fast.Band.valid (r:=21) (k:=4) (s:=2) (by decide +kernel)
theorem rows863 : Fast.Chunk cfg 863 1 :=
  Fast.Band.valid (r:=21) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
