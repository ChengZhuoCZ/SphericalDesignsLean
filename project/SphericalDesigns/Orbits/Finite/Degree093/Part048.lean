import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows421 : Fast.Chunk cfg 421 3 :=
  Fast.Band.valid (r:=11) (k:=30) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 3 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 3 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
