import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows474 : Fast.Chunk cfg 474 1 :=
  Fast.Band.valid (r:=4) (k:=31) (s:=1) (by decide +kernel)
theorem rows475 : Fast.Chunk cfg 475 1 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=1) (by decide +kernel)
theorem rows476 : Fast.Chunk cfg 476 1 :=
  Fast.Band.valid (r:=4) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
