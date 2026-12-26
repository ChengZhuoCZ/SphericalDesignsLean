import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows504 : Fast.Chunk cfg 504 1 :=
  Fast.Band.valid (r:=7) (k:=72) (s:=2) (by decide +kernel)
theorem rows505 : Fast.Chunk cfg 505 1 :=
  Fast.Band.valid (r:=7) (k:=74) (s:=2) (by decide +kernel)
theorem rows506 : Fast.Chunk cfg 506 1 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
