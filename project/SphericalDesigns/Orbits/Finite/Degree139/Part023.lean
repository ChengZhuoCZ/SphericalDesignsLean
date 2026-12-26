import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows136 : Fast.Chunk cfg 136 2 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=2) (by decide +kernel)
theorem rows138 : Fast.Chunk cfg 138 2 :=
  Fast.Band.valid (r:=2) (k:=8) (s:=2) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 2 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
