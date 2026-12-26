import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows522 : Fast.Chunk cfg 522 1 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=2) (by decide +kernel)
theorem rows523 : Fast.Chunk cfg 523 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)
theorem rows524 : Fast.Chunk cfg 524 1 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
