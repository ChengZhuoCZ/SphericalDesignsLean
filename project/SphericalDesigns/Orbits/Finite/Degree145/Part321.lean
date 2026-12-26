import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows963 : Fast.Chunk cfg 963 1 :=
  Fast.Band.valid (r:=16) (k:=72) (s:=2) (by decide +kernel)
theorem rows964 : Fast.Chunk cfg 964 1 :=
  Fast.Band.valid (r:=16) (k:=74) (s:=2) (by decide +kernel)
theorem rows965 : Fast.Chunk cfg 965 1 :=
  Fast.Band.valid (r:=16) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
