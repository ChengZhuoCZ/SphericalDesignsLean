import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows534 : Fast.Chunk cfg 534 3 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)
theorem rows537 : Fast.Chunk cfg 537 3 :=
  Fast.Band.valid (r:=7) (k:=27) (s:=1) (by decide +kernel)
theorem rows540 : Fast.Chunk cfg 540 3 :=
  Fast.Band.valid (r:=7) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
