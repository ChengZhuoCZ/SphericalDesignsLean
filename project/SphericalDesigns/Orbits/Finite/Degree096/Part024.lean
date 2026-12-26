import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows215 : Fast.Chunk cfg 215 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 3 :=
  Fast.Band.valid (r:=2) (k:=33) (s:=1) (by decide +kernel)
theorem rows221 : Fast.Chunk cfg 221 3 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
