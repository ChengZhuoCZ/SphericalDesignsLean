import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows596 : Fast.Chunk cfg 596 3 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)
theorem rows599 : Fast.Chunk cfg 599 3 :=
  Fast.Band.valid (r:=9) (k:=15) (s:=1) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 3 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
