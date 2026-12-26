import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows185 : Fast.Chunk cfg 185 2 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=2) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 2 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=2) (by decide +kernel)
theorem rows189 : Fast.Chunk cfg 189 2 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143
