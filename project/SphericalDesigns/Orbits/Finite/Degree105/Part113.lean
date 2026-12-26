import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows661 : Fast.Chunk cfg 661 2 :=
  Fast.Band.valid (r:=18) (k:=28) (s:=2) (by decide +kernel)
theorem rows663 : Fast.Chunk cfg 663 1 :=
  Fast.Band.valid (r:=18) (k:=32) (s:=2) (by decide +kernel)
theorem rows664 : Fast.Chunk cfg 664 2 :=
  Fast.Band.valid (r:=19) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
