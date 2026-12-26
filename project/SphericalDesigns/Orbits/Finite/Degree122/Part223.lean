import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows669 : Fast.Chunk cfg 669 1 :=
  Fast.Band.valid (r:=6) (k:=52) (s:=1) (by decide +kernel)
theorem rows670 : Fast.Chunk cfg 670 1 :=
  Fast.Band.valid (r:=6) (k:=53) (s:=1) (by decide +kernel)
theorem rows671 : Fast.Chunk cfg 671 1 :=
  Fast.Band.valid (r:=6) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
