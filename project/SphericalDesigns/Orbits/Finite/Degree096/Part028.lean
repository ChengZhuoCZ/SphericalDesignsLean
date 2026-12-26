import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows251 : Fast.Chunk cfg 251 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=1) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 3 :=
  Fast.Band.valid (r:=2) (k:=69) (s:=1) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 3 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
