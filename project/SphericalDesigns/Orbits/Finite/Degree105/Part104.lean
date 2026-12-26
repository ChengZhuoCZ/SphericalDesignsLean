import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows609 : Fast.Chunk cfg 609 2 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=2) (by decide +kernel)
theorem rows611 : Fast.Chunk cfg 611 2 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=2) (by decide +kernel)
theorem rows613 : Fast.Chunk cfg 613 2 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
