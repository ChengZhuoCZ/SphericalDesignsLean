import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows843 : Fast.Chunk cfg 843 1 :=
  Fast.Band.valid (r:=22) (k:=16) (s:=2) (by decide +kernel)
theorem rows844 : Fast.Chunk cfg 844 1 :=
  Fast.Band.valid (r:=22) (k:=18) (s:=2) (by decide +kernel)
theorem rows845 : Fast.Chunk cfg 845 1 :=
  Fast.Band.valid (r:=22) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
