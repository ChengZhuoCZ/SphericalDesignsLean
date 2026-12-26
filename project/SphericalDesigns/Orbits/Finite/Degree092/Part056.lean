import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows497 : Fast.Chunk cfg 497 3 :=
  Fast.Band.valid (r:=7) (k:=15) (s:=1) (by decide +kernel)
theorem rows500 : Fast.Chunk cfg 500 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 3 :=
  Fast.Band.valid (r:=7) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
