import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1134 : Fast.Chunk cfg 1134 1 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)
theorem rows1135 : Fast.Chunk cfg 1135 1 :=
  Fast.Band.valid (r:=11) (k:=3) (s:=1) (by decide +kernel)
theorem rows1136 : Fast.Chunk cfg 1136 1 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
