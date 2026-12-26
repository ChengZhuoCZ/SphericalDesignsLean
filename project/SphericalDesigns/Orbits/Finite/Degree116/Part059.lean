import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows177 : Fast.Chunk cfg 177 1 :=
  Fast.Band.valid (r:=1) (k:=61) (s:=1) (by decide +kernel)
theorem rows178 : Fast.Chunk cfg 178 1 :=
  Fast.Band.valid (r:=1) (k:=62) (s:=1) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 1 :=
  Fast.Band.valid (r:=1) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
