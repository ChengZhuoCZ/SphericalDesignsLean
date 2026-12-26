import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows357 : Fast.Chunk cfg 357 3 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows360 : Fast.Chunk cfg 360 3 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)
theorem rows363 : Fast.Chunk cfg 363 3 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
