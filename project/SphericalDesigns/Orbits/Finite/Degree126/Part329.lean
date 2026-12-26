import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows987 : Fast.Chunk cfg 987 1 :=
  Fast.Band.valid (r:=11) (k:=31) (s:=1) (by decide +kernel)
theorem rows988 : Fast.Chunk cfg 988 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=1) (by decide +kernel)
theorem rows989 : Fast.Chunk cfg 989 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
