import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows441 : Fast.Chunk cfg 441 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)
theorem rows442 : Fast.Chunk cfg 442 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=2) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
