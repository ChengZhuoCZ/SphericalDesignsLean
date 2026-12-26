import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows390 : Fast.Chunk cfg 390 3 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows393 : Fast.Chunk cfg 393 3 :=
  Fast.Band.valid (r:=5) (k:=9) (s:=1) (by decide +kernel)
theorem rows396 : Fast.Chunk cfg 396 3 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
