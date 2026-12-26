import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows927 : Fast.Chunk cfg 927 1 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=1) (by decide +kernel)
theorem rows928 : Fast.Chunk cfg 928 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)
theorem rows929 : Fast.Chunk cfg 929 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
