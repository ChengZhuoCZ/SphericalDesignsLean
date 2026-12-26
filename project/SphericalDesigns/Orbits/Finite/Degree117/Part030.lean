import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 1 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 1 :=
  Fast.Band.valid (r:=1) (k:=66) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 1 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
