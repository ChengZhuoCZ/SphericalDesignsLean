import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows287 : Fast.Chunk cfg 287 3 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)
theorem rows290 : Fast.Chunk cfg 290 3 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 3 :=
  Fast.Band.valid (r:=3) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
