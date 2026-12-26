import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows414 : Fast.Chunk cfg 414 1 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 1 :=
  Fast.Band.valid (r:=7) (k:=62) (s:=2) (by decide +kernel)
theorem rows416 : Fast.Chunk cfg 416 1 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
