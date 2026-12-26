import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows841 : Fast.Chunk cfg 841 2 :=
  Fast.Band.valid (r:=12) (k:=14) (s:=1) (by decide +kernel)
theorem rows843 : Fast.Chunk cfg 843 1 :=
  Fast.Band.valid (r:=12) (k:=16) (s:=1) (by decide +kernel)
theorem rows844 : Fast.Chunk cfg 844 2 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
