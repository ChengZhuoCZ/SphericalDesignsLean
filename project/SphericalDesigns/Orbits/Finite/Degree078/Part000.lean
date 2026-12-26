import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 7 :=
  Fast.Band.valid (r:=0) (k:=1) (s:=1) (by decide +kernel)
theorem rows7 : Fast.Chunk cfg 7 7 :=
  Fast.Band.valid (r:=0) (k:=8) (s:=1) (by decide +kernel)
theorem rows14 : Fast.Chunk cfg 14 7 :=
  Fast.Band.valid (r:=0) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
