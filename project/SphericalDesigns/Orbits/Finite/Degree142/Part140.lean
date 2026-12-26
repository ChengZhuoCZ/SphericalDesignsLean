import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows420 : Fast.Chunk cfg 420 1 :=
  Fast.Band.valid (r:=3) (k:=16) (s:=1) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 1 :=
  Fast.Band.valid (r:=3) (k:=17) (s:=1) (by decide +kernel)
theorem rows422 : Fast.Chunk cfg 422 1 :=
  Fast.Band.valid (r:=3) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
