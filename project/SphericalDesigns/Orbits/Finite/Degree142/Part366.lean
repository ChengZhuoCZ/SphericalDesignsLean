import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1098 : Fast.Chunk cfg 1098 1 :=
  Fast.Band.valid (r:=10) (k:=29) (s:=1) (by decide +kernel)
theorem rows1099 : Fast.Chunk cfg 1099 1 :=
  Fast.Band.valid (r:=10) (k:=30) (s:=1) (by decide +kernel)
theorem rows1100 : Fast.Chunk cfg 1100 1 :=
  Fast.Band.valid (r:=10) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
