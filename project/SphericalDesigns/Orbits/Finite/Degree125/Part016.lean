import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows96 : Fast.Chunk cfg 96 2 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=2) (by decide +kernel)
theorem rows98 : Fast.Chunk cfg 98 2 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 2 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
