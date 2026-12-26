import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 2 :=
  Fast.Band.valid (r:=2) (k:=68) (s:=2) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 2 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 2 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
