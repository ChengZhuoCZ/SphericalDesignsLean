import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows942 : Fast.Chunk cfg 942 1 :=
  Fast.Band.valid (r:=17) (k:=16) (s:=2) (by decide +kernel)
theorem rows943 : Fast.Chunk cfg 943 1 :=
  Fast.Band.valid (r:=17) (k:=18) (s:=2) (by decide +kernel)
theorem rows944 : Fast.Chunk cfg 944 1 :=
  Fast.Band.valid (r:=17) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
