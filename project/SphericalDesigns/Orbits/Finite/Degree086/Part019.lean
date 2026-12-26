import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows225 : Fast.Chunk cfg 225 4 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 4 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=1) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 3 :=
  Fast.Band.valid (r:=2) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
