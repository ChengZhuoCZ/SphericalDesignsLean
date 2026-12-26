import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1170 : Fast.Chunk cfg 1170 1 :=
  Fast.Band.valid (r:=11) (k:=38) (s:=1) (by decide +kernel)
theorem rows1171 : Fast.Chunk cfg 1171 1 :=
  Fast.Band.valid (r:=11) (k:=39) (s:=1) (by decide +kernel)
theorem rows1172 : Fast.Chunk cfg 1172 1 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
