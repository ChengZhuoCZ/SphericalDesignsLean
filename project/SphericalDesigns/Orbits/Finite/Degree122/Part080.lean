import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows240 : Fast.Chunk cfg 240 1 :=
  Fast.Band.valid (r:=2) (k:=3) (s:=1) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 1 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=1) (by decide +kernel)
theorem rows242 : Fast.Chunk cfg 242 1 :=
  Fast.Band.valid (r:=2) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
