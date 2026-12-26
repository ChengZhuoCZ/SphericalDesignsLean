import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows927 : Fast.Chunk cfg 927 1 :=
  Fast.Band.valid (r:=16) (k:=64) (s:=2) (by decide +kernel)
theorem rows928 : Fast.Chunk cfg 928 1 :=
  Fast.Band.valid (r:=16) (k:=66) (s:=2) (by decide +kernel)
theorem rows929 : Fast.Chunk cfg 929 1 :=
  Fast.Band.valid (r:=16) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
