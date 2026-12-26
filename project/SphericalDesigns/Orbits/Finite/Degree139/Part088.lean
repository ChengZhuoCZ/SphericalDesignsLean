import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows521 : Fast.Chunk cfg 521 2 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)
theorem rows523 : Fast.Chunk cfg 523 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
