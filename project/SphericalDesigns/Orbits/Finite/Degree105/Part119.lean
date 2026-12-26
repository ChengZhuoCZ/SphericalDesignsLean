import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows694 : Fast.Chunk cfg 694 2 :=
  Fast.Band.valid (r:=21) (k:=4) (s:=2) (by decide +kernel)
theorem rows696 : Fast.Chunk cfg 696 2 :=
  Fast.Band.valid (r:=21) (k:=8) (s:=2) (by decide +kernel)
theorem rows698 : Fast.Chunk cfg 698 2 :=
  Fast.Band.valid (r:=21) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
