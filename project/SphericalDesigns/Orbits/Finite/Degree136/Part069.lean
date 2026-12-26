import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows207 : Fast.Chunk cfg 207 1 :=
  Fast.Band.valid (r:=1) (k:=71) (s:=1) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 1 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 1 :=
  Fast.Band.valid (r:=1) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
