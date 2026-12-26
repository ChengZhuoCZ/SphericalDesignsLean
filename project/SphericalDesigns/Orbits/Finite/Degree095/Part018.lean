import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows305 : Fast.Chunk cfg 305 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 4 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
