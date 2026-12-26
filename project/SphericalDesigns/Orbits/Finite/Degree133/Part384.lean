import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1152 : Fast.Chunk cfg 1152 1 :=
  Fast.Band.valid (r:=32) (k:=2) (s:=2) (by decide +kernel)
theorem rows1153 : Fast.Chunk cfg 1153 1 :=
  Fast.Band.valid (r:=32) (k:=4) (s:=2) (by decide +kernel)
theorem rows1154 : Fast.Chunk cfg 1154 1 :=
  Fast.Band.valid (r:=33) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
