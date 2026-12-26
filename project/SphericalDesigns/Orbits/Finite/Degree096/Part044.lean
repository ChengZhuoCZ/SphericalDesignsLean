import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows393 : Fast.Chunk cfg 393 3 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)
theorem rows396 : Fast.Chunk cfg 396 3 :=
  Fast.Band.valid (r:=4) (k:=57) (s:=1) (by decide +kernel)
theorem rows399 : Fast.Chunk cfg 399 3 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
