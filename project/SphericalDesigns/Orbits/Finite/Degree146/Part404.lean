import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1212 : Fast.Chunk cfg 1212 1 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=1) (by decide +kernel)
theorem rows1213 : Fast.Chunk cfg 1213 1 :=
  Fast.Band.valid (r:=11) (k:=37) (s:=1) (by decide +kernel)
theorem rows1214 : Fast.Chunk cfg 1214 1 :=
  Fast.Band.valid (r:=11) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
