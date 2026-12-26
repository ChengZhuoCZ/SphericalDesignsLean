import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows569 : Fast.Chunk cfg 569 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 3 :=
  Fast.Band.valid (r:=8) (k:=21) (s:=1) (by decide +kernel)
theorem rows575 : Fast.Chunk cfg 575 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
