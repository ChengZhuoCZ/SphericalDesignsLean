import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows566 : Fast.Chunk cfg 566 2 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=1) (by decide +kernel)
theorem rows568 : Fast.Chunk cfg 568 1 :=
  Fast.Band.valid (r:=5) (k:=74) (s:=1) (by decide +kernel)
theorem rows569 : Fast.Chunk cfg 569 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
