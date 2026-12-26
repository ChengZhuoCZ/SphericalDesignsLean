import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows405 : Fast.Chunk cfg 405 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows406 : Fast.Chunk cfg 406 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=2) (by decide +kernel)
theorem rows407 : Fast.Chunk cfg 407 1 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
