import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows353 : Fast.Chunk cfg 353 2 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)
theorem rows355 : Fast.Chunk cfg 355 2 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=2) (by decide +kernel)
theorem rows357 : Fast.Chunk cfg 357 2 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
