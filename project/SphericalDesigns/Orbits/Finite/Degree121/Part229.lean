import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows687 : Fast.Chunk cfg 687 1 :=
  Fast.Band.valid (r:=14) (k:=32) (s:=2) (by decide +kernel)
theorem rows688 : Fast.Chunk cfg 688 1 :=
  Fast.Band.valid (r:=14) (k:=34) (s:=2) (by decide +kernel)
theorem rows689 : Fast.Chunk cfg 689 1 :=
  Fast.Band.valid (r:=14) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
