import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1182 : Fast.Chunk cfg 1182 1 :=
  Fast.Band.valid (r:=11) (k:=50) (s:=1) (by decide +kernel)
theorem rows1183 : Fast.Chunk cfg 1183 1 :=
  Fast.Band.valid (r:=11) (k:=51) (s:=1) (by decide +kernel)
theorem rows1184 : Fast.Chunk cfg 1184 1 :=
  Fast.Band.valid (r:=11) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
