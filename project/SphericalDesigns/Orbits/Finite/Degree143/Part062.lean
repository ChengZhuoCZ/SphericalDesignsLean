import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows371 : Fast.Chunk cfg 371 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows373 : Fast.Chunk cfg 373 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=2) (by decide +kernel)
theorem rows375 : Fast.Chunk cfg 375 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
