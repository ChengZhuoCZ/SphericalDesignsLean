import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows738 : Fast.Chunk cfg 738 1 :=
  Fast.Band.valid (r:=16) (k:=6) (s:=2) (by decide +kernel)
theorem rows739 : Fast.Chunk cfg 739 1 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=2) (by decide +kernel)
theorem rows740 : Fast.Chunk cfg 740 1 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
