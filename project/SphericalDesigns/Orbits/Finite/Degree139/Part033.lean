import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows196 : Fast.Chunk cfg 196 2 :=
  Fast.Band.valid (r:=3) (k:=4) (s:=2) (by decide +kernel)
theorem rows198 : Fast.Chunk cfg 198 2 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=2) (by decide +kernel)
theorem rows200 : Fast.Chunk cfg 200 2 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
