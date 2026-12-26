import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1140 : Fast.Chunk cfg 1140 1 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)
theorem rows1141 : Fast.Chunk cfg 1141 1 :=
  Fast.Band.valid (r:=11) (k:=9) (s:=1) (by decide +kernel)
theorem rows1142 : Fast.Chunk cfg 1142 1 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
