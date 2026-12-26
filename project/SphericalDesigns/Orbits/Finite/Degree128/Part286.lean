import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows858 : Fast.Chunk cfg 858 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)
theorem rows859 : Fast.Chunk cfg 859 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)
theorem rows860 : Fast.Chunk cfg 860 1 :=
  Fast.Band.valid (r:=10) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
