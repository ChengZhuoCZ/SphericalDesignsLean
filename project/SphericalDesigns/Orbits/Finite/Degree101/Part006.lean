import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows134 : Fast.Chunk cfg 134 8 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 8 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=2) (by decide +kernel)
theorem rows150 : Fast.Chunk cfg 150 8 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101
