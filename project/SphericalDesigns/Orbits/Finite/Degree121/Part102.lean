import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows306 : Fast.Chunk cfg 306 1 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=2) (by decide +kernel)
theorem rows307 : Fast.Chunk cfg 307 1 :=
  Fast.Band.valid (r:=5) (k:=46) (s:=2) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 1 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
