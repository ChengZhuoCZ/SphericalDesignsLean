import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows337 : Fast.Chunk cfg 337 5 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=1) (by decide +kernel)
theorem rows342 : Fast.Chunk cfg 342 7 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows349 : Fast.Chunk cfg 349 2 :=
  Fast.Band.valid (r:=7) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
