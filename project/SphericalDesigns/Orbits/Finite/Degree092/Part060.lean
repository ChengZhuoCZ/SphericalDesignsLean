import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows531 : Fast.Chunk cfg 531 3 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)
theorem rows534 : Fast.Chunk cfg 534 3 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)
theorem rows537 : Fast.Chunk cfg 537 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
