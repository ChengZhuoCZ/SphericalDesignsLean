import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows987 : Fast.Chunk cfg 987 1 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)
theorem rows988 : Fast.Chunk cfg 988 1 :=
  Fast.Band.valid (r:=8) (k:=37) (s:=1) (by decide +kernel)
theorem rows989 : Fast.Chunk cfg 989 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
