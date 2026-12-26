import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows894 : Fast.Chunk cfg 894 1 :=
  Fast.Band.valid (r:=27) (k:=8) (s:=2) (by decide +kernel)
theorem rows895 : Fast.Chunk cfg 895 1 :=
  Fast.Band.valid (r:=28) (k:=0) (s:=2) (by decide +kernel)
theorem rows896 : Fast.Chunk cfg 896 1 :=
  Fast.Band.valid (r:=28) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
