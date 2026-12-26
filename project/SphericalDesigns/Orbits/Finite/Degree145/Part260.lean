import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows780 : Fast.Chunk cfg 780 1 :=
  Fast.Band.valid (r:=12) (k:=74) (s:=2) (by decide +kernel)
theorem rows781 : Fast.Chunk cfg 781 1 :=
  Fast.Band.valid (r:=12) (k:=76) (s:=2) (by decide +kernel)
theorem rows782 : Fast.Chunk cfg 782 1 :=
  Fast.Band.valid (r:=12) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
