import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows927 : Fast.Chunk cfg 927 1 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)
theorem rows928 : Fast.Chunk cfg 928 1 :=
  Fast.Band.valid (r:=16) (k:=2) (s:=2) (by decide +kernel)
theorem rows929 : Fast.Chunk cfg 929 1 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
