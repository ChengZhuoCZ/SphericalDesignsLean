import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows218 : Fast.Chunk cfg 218 9 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 9 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 6 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
