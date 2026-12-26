import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows303 : Fast.Chunk cfg 303 1 :=
  Fast.Band.valid (r:=5) (k:=38) (s:=2) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 1 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 1 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
