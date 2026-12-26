import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows942 : Fast.Chunk cfg 942 1 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=1) (by decide +kernel)
theorem rows943 : Fast.Chunk cfg 943 1 :=
  Fast.Band.valid (r:=9) (k:=17) (s:=1) (by decide +kernel)
theorem rows944 : Fast.Chunk cfg 944 1 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
