import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows795 : Fast.Chunk cfg 795 1 :=
  Fast.Band.valid (r:=19) (k:=34) (s:=2) (by decide +kernel)
theorem rows796 : Fast.Chunk cfg 796 1 :=
  Fast.Band.valid (r:=19) (k:=36) (s:=2) (by decide +kernel)
theorem rows797 : Fast.Chunk cfg 797 1 :=
  Fast.Band.valid (r:=19) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
