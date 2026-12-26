import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1098 : Fast.Chunk cfg 1098 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=1) (by decide +kernel)
theorem rows1099 : Fast.Chunk cfg 1099 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)
theorem rows1100 : Fast.Chunk cfg 1100 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
