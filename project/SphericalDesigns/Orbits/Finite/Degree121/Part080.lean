import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows240 : Fast.Chunk cfg 240 1 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 1 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows242 : Fast.Chunk cfg 242 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
