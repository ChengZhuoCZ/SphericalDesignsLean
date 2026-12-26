import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1191 : Fast.Chunk cfg 1191 1 :=
  Fast.Band.valid (r:=25) (k:=34) (s:=2) (by decide +kernel)
theorem rows1192 : Fast.Chunk cfg 1192 1 :=
  Fast.Band.valid (r:=25) (k:=36) (s:=2) (by decide +kernel)
theorem rows1193 : Fast.Chunk cfg 1193 1 :=
  Fast.Band.valid (r:=25) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
