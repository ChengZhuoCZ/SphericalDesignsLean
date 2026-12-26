import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1005 : Fast.Chunk cfg 1005 1 :=
  Fast.Band.valid (r:=15) (k:=1) (s:=1) (by decide +kernel)
theorem rows1006 : Fast.Chunk cfg 1006 1 :=
  Fast.Band.valid (r:=15) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
