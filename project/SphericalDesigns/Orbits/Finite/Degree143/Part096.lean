import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows575 : Fast.Chunk cfg 575 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)
theorem rows577 : Fast.Chunk cfg 577 2 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows579 : Fast.Chunk cfg 579 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
