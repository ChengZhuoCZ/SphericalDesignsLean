import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows150 : Fast.Chunk cfg 150 2 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 2 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=1) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 2 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
