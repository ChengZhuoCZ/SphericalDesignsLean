import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows687 : Fast.Chunk cfg 687 1 :=
  Fast.Band.valid (r:=5) (k:=83) (s:=1) (by decide +kernel)
theorem rows688 : Fast.Chunk cfg 688 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=1) (by decide +kernel)
theorem rows689 : Fast.Chunk cfg 689 1 :=
  Fast.Band.valid (r:=5) (k:=85) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
