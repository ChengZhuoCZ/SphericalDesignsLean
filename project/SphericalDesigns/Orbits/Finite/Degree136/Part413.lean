import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1239 : Fast.Chunk cfg 1239 1 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=1) (by decide +kernel)
theorem rows1240 : Fast.Chunk cfg 1240 1 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
