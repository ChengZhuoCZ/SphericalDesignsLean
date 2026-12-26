import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows741 : Fast.Chunk cfg 741 1 :=
  Fast.Band.valid (r:=11) (k:=98) (s:=2) (by decide +kernel)
theorem rows742 : Fast.Chunk cfg 742 1 :=
  Fast.Band.valid (r:=11) (k:=100) (s:=2) (by decide +kernel)
theorem rows743 : Fast.Chunk cfg 743 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
