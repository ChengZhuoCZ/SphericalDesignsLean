import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 1 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows61 : Fast.Chunk cfg 61 1 :=
  Fast.Band.valid (r:=1) (k:=2) (s:=2) (by decide +kernel)
theorem rows62 : Fast.Chunk cfg 62 1 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
