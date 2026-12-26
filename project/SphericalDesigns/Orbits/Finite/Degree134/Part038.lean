import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows114 : Fast.Chunk cfg 114 1 :=
  Fast.Band.valid (r:=0) (k:=115) (s:=1) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 1 :=
  Fast.Band.valid (r:=0) (k:=116) (s:=1) (by decide +kernel)
theorem rows116 : Fast.Chunk cfg 116 1 :=
  Fast.Band.valid (r:=0) (k:=117) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
