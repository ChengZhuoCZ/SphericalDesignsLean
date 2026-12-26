import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows924 : Fast.Chunk cfg 924 1 :=
  Fast.Band.valid (r:=8) (k:=69) (s:=1) (by decide +kernel)
theorem rows925 : Fast.Chunk cfg 925 1 :=
  Fast.Band.valid (r:=8) (k:=70) (s:=1) (by decide +kernel)
theorem rows926 : Fast.Chunk cfg 926 1 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
