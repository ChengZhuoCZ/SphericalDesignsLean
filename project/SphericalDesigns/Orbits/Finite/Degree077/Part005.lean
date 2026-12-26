import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows125 : Fast.Chunk cfg 125 9 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=2) (by decide +kernel)
theorem rows137 : Fast.Chunk cfg 137 9 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
