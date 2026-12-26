import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 7 :=
  Fast.Band.valid (r:=3) (k:=21) (s:=1) (by decide +kernel)
theorem rows228 : Fast.Chunk cfg 228 7 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 7 :=
  Fast.Band.valid (r:=3) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
