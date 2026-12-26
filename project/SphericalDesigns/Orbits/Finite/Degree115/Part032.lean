import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows367 : Fast.Chunk cfg 367 4 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=2) (by decide +kernel)
theorem rows371 : Fast.Chunk cfg 371 4 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=2) (by decide +kernel)
theorem rows375 : Fast.Chunk cfg 375 2 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
