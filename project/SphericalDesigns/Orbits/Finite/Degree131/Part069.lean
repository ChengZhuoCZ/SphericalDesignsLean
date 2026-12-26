import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows413 : Fast.Chunk cfg 413 2 :=
  Fast.Band.valid (r:=7) (k:=72) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
