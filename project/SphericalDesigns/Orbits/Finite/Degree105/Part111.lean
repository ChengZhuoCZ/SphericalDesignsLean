import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows649 : Fast.Chunk cfg 649 2 :=
  Fast.Band.valid (r:=18) (k:=4) (s:=2) (by decide +kernel)
theorem rows651 : Fast.Chunk cfg 651 2 :=
  Fast.Band.valid (r:=18) (k:=8) (s:=2) (by decide +kernel)
theorem rows653 : Fast.Chunk cfg 653 2 :=
  Fast.Band.valid (r:=18) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
