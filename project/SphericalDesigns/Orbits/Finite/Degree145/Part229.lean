import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows687 : Fast.Chunk cfg 687 1 :=
  Fast.Band.valid (r:=10) (k:=96) (s:=2) (by decide +kernel)
theorem rows688 : Fast.Chunk cfg 688 1 :=
  Fast.Band.valid (r:=10) (k:=98) (s:=2) (by decide +kernel)
theorem rows689 : Fast.Chunk cfg 689 1 :=
  Fast.Band.valid (r:=10) (k:=100) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
