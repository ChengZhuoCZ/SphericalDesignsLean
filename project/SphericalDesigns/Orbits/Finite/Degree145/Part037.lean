import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows111 : Fast.Chunk cfg 111 1 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=2) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 1 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows113 : Fast.Chunk cfg 113 1 :=
  Fast.Band.valid (r:=1) (k:=82) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
