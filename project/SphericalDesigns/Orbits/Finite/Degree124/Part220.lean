import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows660 : Fast.Chunk cfg 660 1 :=
  Fast.Band.valid (r:=6) (k:=31) (s:=1) (by decide +kernel)
theorem rows661 : Fast.Chunk cfg 661 1 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=1) (by decide +kernel)
theorem rows662 : Fast.Chunk cfg 662 1 :=
  Fast.Band.valid (r:=6) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
