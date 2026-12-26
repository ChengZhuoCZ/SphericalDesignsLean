import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 1 :=
  Fast.Band.valid (r:=0) (k:=73) (s:=1) (by decide +kernel)
theorem rows73 : Fast.Chunk cfg 73 1 :=
  Fast.Band.valid (r:=0) (k:=74) (s:=1) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 1 :=
  Fast.Band.valid (r:=0) (k:=75) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
