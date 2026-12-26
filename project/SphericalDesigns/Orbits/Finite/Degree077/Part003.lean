import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows74 : Fast.Chunk cfg 74 9 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows83 : Fast.Chunk cfg 83 9 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 9 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
