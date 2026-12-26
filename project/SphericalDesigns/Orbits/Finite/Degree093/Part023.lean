import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows202 : Fast.Chunk cfg 202 3 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=2) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 3 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 3 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
