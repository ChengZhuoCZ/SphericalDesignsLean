import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows942 : Fast.Chunk cfg 942 1 :=
  Fast.Band.valid (r:=10) (k:=33) (s:=1) (by decide +kernel)
theorem rows943 : Fast.Chunk cfg 943 1 :=
  Fast.Band.valid (r:=10) (k:=34) (s:=1) (by decide +kernel)
theorem rows944 : Fast.Chunk cfg 944 1 :=
  Fast.Band.valid (r:=10) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
