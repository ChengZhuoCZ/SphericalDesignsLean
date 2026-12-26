import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows468 : Fast.Chunk cfg 468 1 :=
  Fast.Band.valid (r:=4) (k:=17) (s:=1) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 1 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows470 : Fast.Chunk cfg 470 1 :=
  Fast.Band.valid (r:=4) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
