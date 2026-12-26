import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows332 : Fast.Chunk cfg 332 3 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 3 :=
  Fast.Band.valid (r:=3) (k:=69) (s:=1) (by decide +kernel)
theorem rows338 : Fast.Chunk cfg 338 1 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
