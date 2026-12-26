import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1254 : Fast.Chunk cfg 1254 1 :=
  Fast.Band.valid (r:=12) (k:=19) (s:=1) (by decide +kernel)
theorem rows1255 : Fast.Chunk cfg 1255 1 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=1) (by decide +kernel)
theorem rows1256 : Fast.Chunk cfg 1256 1 :=
  Fast.Band.valid (r:=12) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
