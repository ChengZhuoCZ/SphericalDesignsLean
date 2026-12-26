import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows413 : Fast.Chunk cfg 413 2 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 2 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
