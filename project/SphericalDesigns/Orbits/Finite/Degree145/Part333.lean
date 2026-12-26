import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows999 : Fast.Chunk cfg 999 1 :=
  Fast.Band.valid (r:=17) (k:=62) (s:=2) (by decide +kernel)
theorem rows1000 : Fast.Chunk cfg 1000 1 :=
  Fast.Band.valid (r:=17) (k:=64) (s:=2) (by decide +kernel)
theorem rows1001 : Fast.Chunk cfg 1001 1 :=
  Fast.Band.valid (r:=17) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
