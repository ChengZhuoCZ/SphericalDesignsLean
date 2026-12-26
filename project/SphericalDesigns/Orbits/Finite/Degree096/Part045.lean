import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows402 : Fast.Chunk cfg 402 2 :=
  Fast.Band.valid (r:=4) (k:=63) (s:=1) (by decide +kernel)
theorem rows404 : Fast.Chunk cfg 404 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 3 :=
  Fast.Band.valid (r:=5) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
