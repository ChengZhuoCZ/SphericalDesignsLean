import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows683 : Fast.Chunk cfg 683 2 :=
  Fast.Band.valid (r:=20) (k:=8) (s:=2) (by decide +kernel)
theorem rows685 : Fast.Chunk cfg 685 2 :=
  Fast.Band.valid (r:=20) (k:=12) (s:=2) (by decide +kernel)
theorem rows687 : Fast.Chunk cfg 687 2 :=
  Fast.Band.valid (r:=20) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
