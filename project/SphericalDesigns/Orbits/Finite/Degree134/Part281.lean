import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows843 : Fast.Chunk cfg 843 1 :=
  Fast.Band.valid (r:=7) (k:=67) (s:=1) (by decide +kernel)
theorem rows844 : Fast.Chunk cfg 844 1 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=1) (by decide +kernel)
theorem rows845 : Fast.Chunk cfg 845 1 :=
  Fast.Band.valid (r:=7) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
