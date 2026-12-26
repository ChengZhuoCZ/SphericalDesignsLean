import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows451 : Fast.Chunk cfg 451 2 :=
  Fast.Band.valid (r:=9) (k:=4) (s:=2) (by decide +kernel)
theorem rows453 : Fast.Chunk cfg 453 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=2) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
