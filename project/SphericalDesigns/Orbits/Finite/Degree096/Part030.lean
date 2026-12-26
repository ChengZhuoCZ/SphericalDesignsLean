import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows269 : Fast.Chunk cfg 269 3 :=
  Fast.Band.valid (r:=3) (k:=3) (s:=1) (by decide +kernel)
theorem rows272 : Fast.Chunk cfg 272 3 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=1) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 3 :=
  Fast.Band.valid (r:=3) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
