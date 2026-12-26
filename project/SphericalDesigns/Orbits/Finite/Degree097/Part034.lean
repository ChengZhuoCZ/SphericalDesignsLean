import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows300 : Fast.Chunk cfg 300 3 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 3 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=2) (by decide +kernel)
theorem rows306 : Fast.Chunk cfg 306 3 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
