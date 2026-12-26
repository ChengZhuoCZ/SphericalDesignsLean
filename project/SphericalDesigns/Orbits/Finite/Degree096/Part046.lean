import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows410 : Fast.Chunk cfg 410 3 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows413 : Fast.Chunk cfg 413 3 :=
  Fast.Band.valid (r:=5) (k:=9) (s:=1) (by decide +kernel)
theorem rows416 : Fast.Chunk cfg 416 3 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
