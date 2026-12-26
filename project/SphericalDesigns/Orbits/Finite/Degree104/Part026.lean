import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows156 : Fast.Chunk cfg 156 2 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=1) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 2 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=1) (by decide +kernel)
theorem rows160 : Fast.Chunk cfg 160 2 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
