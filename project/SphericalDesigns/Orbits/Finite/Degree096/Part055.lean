import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows491 : Fast.Chunk cfg 491 3 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)
theorem rows494 : Fast.Chunk cfg 494 3 :=
  Fast.Band.valid (r:=6) (k:=33) (s:=1) (by decide +kernel)
theorem rows497 : Fast.Chunk cfg 497 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
