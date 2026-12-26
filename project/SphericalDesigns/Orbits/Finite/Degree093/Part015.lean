import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows133 : Fast.Chunk cfg 133 1 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 3 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 3 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
