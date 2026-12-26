import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows594 : Fast.Chunk cfg 594 2 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=2) (by decide +kernel)
theorem rows596 : Fast.Chunk cfg 596 2 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)
theorem rows598 : Fast.Chunk cfg 598 2 :=
  Fast.Band.valid (r:=13) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
