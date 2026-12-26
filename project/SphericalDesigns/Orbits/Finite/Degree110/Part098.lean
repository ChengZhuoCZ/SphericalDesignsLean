import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows582 : Fast.Chunk cfg 582 2 :=
  Fast.Band.valid (r:=7) (k:=16) (s:=1) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 2 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)
theorem rows586 : Fast.Chunk cfg 586 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
