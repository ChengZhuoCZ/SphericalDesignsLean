import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows696 : Fast.Chunk cfg 696 1 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows697 : Fast.Chunk cfg 697 1 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=2) (by decide +kernel)
theorem rows698 : Fast.Chunk cfg 698 1 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
