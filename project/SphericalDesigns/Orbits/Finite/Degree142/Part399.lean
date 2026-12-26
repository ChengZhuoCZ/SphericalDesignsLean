import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1197 : Fast.Chunk cfg 1197 1 :=
  Fast.Band.valid (r:=12) (k:=10) (s:=1) (by decide +kernel)
theorem rows1198 : Fast.Chunk cfg 1198 1 :=
  Fast.Band.valid (r:=12) (k:=11) (s:=1) (by decide +kernel)
theorem rows1199 : Fast.Chunk cfg 1199 1 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
