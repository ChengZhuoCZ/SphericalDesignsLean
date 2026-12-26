import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 1 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)
theorem rows67 : Fast.Chunk cfg 67 1 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=2) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 1 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
