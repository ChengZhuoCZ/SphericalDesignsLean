import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows72 : Fast.Chunk cfg 72 5 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 5 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=2) (by decide +kernel)
theorem rows82 : Fast.Chunk cfg 82 1 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
