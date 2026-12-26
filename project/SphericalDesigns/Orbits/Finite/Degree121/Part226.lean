import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows678 : Fast.Chunk cfg 678 1 :=
  Fast.Band.valid (r:=14) (k:=14) (s:=2) (by decide +kernel)
theorem rows679 : Fast.Chunk cfg 679 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=2) (by decide +kernel)
theorem rows680 : Fast.Chunk cfg 680 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
