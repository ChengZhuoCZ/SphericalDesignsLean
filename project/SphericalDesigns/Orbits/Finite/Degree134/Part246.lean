import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows738 : Fast.Chunk cfg 738 1 :=
  Fast.Band.valid (r:=6) (k:=49) (s:=1) (by decide +kernel)
theorem rows739 : Fast.Chunk cfg 739 1 :=
  Fast.Band.valid (r:=6) (k:=50) (s:=1) (by decide +kernel)
theorem rows740 : Fast.Chunk cfg 740 1 :=
  Fast.Band.valid (r:=6) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
