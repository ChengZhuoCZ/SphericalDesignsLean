import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows696 : Fast.Chunk cfg 696 1 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=1) (by decide +kernel)
theorem rows697 : Fast.Chunk cfg 697 1 :=
  Fast.Band.valid (r:=5) (k:=93) (s:=1) (by decide +kernel)
theorem rows698 : Fast.Chunk cfg 698 1 :=
  Fast.Band.valid (r:=5) (k:=94) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
