import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows150 : Fast.Chunk cfg 150 2 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 2 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=2) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 2 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
