import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1050 : Fast.Chunk cfg 1050 1 :=
  Fast.Band.valid (r:=10) (k:=41) (s:=1) (by decide +kernel)
theorem rows1051 : Fast.Chunk cfg 1051 1 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=1) (by decide +kernel)
theorem rows1052 : Fast.Chunk cfg 1052 1 :=
  Fast.Band.valid (r:=10) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
