import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows18 : Fast.Chunk cfg 18 1 :=
  Fast.Band.valid (r:=0) (k:=38) (s:=2) (by decide +kernel)
theorem rows19 : Fast.Chunk cfg 19 1 :=
  Fast.Band.valid (r:=0) (k:=40) (s:=2) (by decide +kernel)
theorem rows20 : Fast.Chunk cfg 20 1 :=
  Fast.Band.valid (r:=0) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
