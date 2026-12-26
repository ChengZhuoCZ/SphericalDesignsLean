import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows99 : Fast.Chunk cfg 99 3 :=
  Fast.Band.valid (r:=1) (k:=3) (s:=1) (by decide +kernel)
theorem rows102 : Fast.Chunk cfg 102 3 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=1) (by decide +kernel)
theorem rows105 : Fast.Chunk cfg 105 3 :=
  Fast.Band.valid (r:=1) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
