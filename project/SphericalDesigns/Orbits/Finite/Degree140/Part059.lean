import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows177 : Fast.Chunk cfg 177 1 :=
  Fast.Band.valid (r:=1) (k:=37) (s:=1) (by decide +kernel)
theorem rows178 : Fast.Chunk cfg 178 1 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=1) (by decide +kernel)
theorem rows179 : Fast.Chunk cfg 179 1 :=
  Fast.Band.valid (r:=1) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
