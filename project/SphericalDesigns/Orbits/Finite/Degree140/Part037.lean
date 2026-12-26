import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows111 : Fast.Chunk cfg 111 1 :=
  Fast.Band.valid (r:=0) (k:=112) (s:=1) (by decide +kernel)
theorem rows112 : Fast.Chunk cfg 112 1 :=
  Fast.Band.valid (r:=0) (k:=113) (s:=1) (by decide +kernel)
theorem rows113 : Fast.Chunk cfg 113 1 :=
  Fast.Band.valid (r:=0) (k:=114) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
