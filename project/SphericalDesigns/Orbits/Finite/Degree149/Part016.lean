import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows96 : Fast.Chunk cfg 96 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=2) (by decide +kernel)
theorem rows98 : Fast.Chunk cfg 98 2 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 2 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
