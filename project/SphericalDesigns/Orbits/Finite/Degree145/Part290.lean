import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows870 : Fast.Chunk cfg 870 1 :=
  Fast.Band.valid (r:=14) (k:=62) (s:=2) (by decide +kernel)
theorem rows871 : Fast.Chunk cfg 871 1 :=
  Fast.Band.valid (r:=14) (k:=64) (s:=2) (by decide +kernel)
theorem rows872 : Fast.Chunk cfg 872 1 :=
  Fast.Band.valid (r:=14) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
