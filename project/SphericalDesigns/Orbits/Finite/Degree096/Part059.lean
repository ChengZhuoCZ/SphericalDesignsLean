import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows525 : Fast.Chunk cfg 525 3 :=
  Fast.Band.valid (r:=7) (k:=15) (s:=1) (by decide +kernel)
theorem rows528 : Fast.Chunk cfg 528 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)
theorem rows531 : Fast.Chunk cfg 531 3 :=
  Fast.Band.valid (r:=7) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
