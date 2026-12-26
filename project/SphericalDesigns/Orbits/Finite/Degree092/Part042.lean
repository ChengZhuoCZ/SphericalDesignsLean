import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows374 : Fast.Chunk cfg 374 3 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)
theorem rows377 : Fast.Chunk cfg 377 3 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)
theorem rows380 : Fast.Chunk cfg 380 3 :=
  Fast.Band.valid (r:=4) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
