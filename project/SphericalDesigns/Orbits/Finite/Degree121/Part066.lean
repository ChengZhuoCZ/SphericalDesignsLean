import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows198 : Fast.Chunk cfg 198 1 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 1 :=
  Fast.Band.valid (r:=3) (k:=46) (s:=2) (by decide +kernel)
theorem rows200 : Fast.Chunk cfg 200 1 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
