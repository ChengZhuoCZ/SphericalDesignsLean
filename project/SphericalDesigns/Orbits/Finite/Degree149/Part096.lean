import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows571 : Fast.Chunk cfg 571 2 :=
  Fast.Band.valid (r:=12) (k:=4) (s:=2) (by decide +kernel)
theorem rows573 : Fast.Chunk cfg 573 2 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=2) (by decide +kernel)
theorem rows575 : Fast.Chunk cfg 575 2 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
