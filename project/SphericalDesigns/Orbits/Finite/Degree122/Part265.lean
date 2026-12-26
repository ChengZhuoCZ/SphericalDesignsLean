import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows795 : Fast.Chunk cfg 795 1 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)
theorem rows796 : Fast.Chunk cfg 796 1 :=
  Fast.Band.valid (r:=8) (k:=37) (s:=1) (by decide +kernel)
theorem rows797 : Fast.Chunk cfg 797 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
