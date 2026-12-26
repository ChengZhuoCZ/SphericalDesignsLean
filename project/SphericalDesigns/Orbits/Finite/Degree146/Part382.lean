import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1146 : Fast.Chunk cfg 1146 1 :=
  Fast.Band.valid (r:=10) (k:=37) (s:=1) (by decide +kernel)
theorem rows1147 : Fast.Chunk cfg 1147 1 :=
  Fast.Band.valid (r:=10) (k:=38) (s:=1) (by decide +kernel)
theorem rows1148 : Fast.Chunk cfg 1148 1 :=
  Fast.Band.valid (r:=10) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
