import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows146 : Fast.Chunk cfg 146 9 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 9 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=2) (by decide +kernel)
theorem rows164 : Fast.Chunk cfg 164 9 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
