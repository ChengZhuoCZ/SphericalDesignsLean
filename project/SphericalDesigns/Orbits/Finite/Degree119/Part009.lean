import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows107 : Fast.Chunk cfg 107 4 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=2) (by decide +kernel)
theorem rows111 : Fast.Chunk cfg 111 3 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=2) (by decide +kernel)
theorem rows114 : Fast.Chunk cfg 114 4 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
