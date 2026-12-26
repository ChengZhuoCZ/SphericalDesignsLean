import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows457 : Fast.Chunk cfg 457 2 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=2) (by decide +kernel)
theorem rows459 : Fast.Chunk cfg 459 2 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=2) (by decide +kernel)
theorem rows461 : Fast.Chunk cfg 461 2 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
