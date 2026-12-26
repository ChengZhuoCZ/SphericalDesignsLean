import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows942 : Fast.Chunk cfg 942 1 :=
  Fast.Band.valid (r:=7) (k:=82) (s:=1) (by decide +kernel)
theorem rows943 : Fast.Chunk cfg 943 1 :=
  Fast.Band.valid (r:=7) (k:=83) (s:=1) (by decide +kernel)
theorem rows944 : Fast.Chunk cfg 944 1 :=
  Fast.Band.valid (r:=7) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
