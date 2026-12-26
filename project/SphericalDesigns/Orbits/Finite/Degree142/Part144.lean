import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows432 : Fast.Chunk cfg 432 1 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=1) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 1 :=
  Fast.Band.valid (r:=3) (k:=29) (s:=1) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 1 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
