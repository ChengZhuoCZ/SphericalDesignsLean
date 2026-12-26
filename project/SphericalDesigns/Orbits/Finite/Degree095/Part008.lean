import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows137 : Fast.Chunk cfg 137 6 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=2) (by decide +kernel)
theorem rows143 : Fast.Chunk cfg 143 6 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 6 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
