import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows371 : Fast.Chunk cfg 371 4 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows375 : Fast.Chunk cfg 375 4 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=2) (by decide +kernel)
theorem rows379 : Fast.Chunk cfg 379 4 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
