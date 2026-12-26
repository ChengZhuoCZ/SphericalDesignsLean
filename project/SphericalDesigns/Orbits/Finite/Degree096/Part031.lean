import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows278 : Fast.Chunk cfg 278 3 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)
theorem rows281 : Fast.Chunk cfg 281 3 :=
  Fast.Band.valid (r:=3) (k:=15) (s:=1) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 3 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
