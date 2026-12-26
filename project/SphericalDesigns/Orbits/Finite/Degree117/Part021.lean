import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows63 : Fast.Chunk cfg 63 1 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=2) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 1 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 1 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
