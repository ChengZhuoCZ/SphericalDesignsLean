import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 2 :=
  Fast.Band.valid (r:=4) (k:=78) (s:=2) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 3 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
