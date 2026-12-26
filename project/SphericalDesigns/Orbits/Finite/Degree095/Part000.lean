import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 6 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows6 : Fast.Chunk cfg 6 6 :=
  Fast.Band.valid (r:=0) (k:=14) (s:=2) (by decide +kernel)
theorem rows12 : Fast.Chunk cfg 12 6 :=
  Fast.Band.valid (r:=0) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
