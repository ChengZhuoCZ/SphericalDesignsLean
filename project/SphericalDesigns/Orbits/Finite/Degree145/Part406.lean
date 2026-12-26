import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1218 : Fast.Chunk cfg 1218 1 :=
  Fast.Band.valid (r:=24) (k:=38) (s:=2) (by decide +kernel)
theorem rows1219 : Fast.Chunk cfg 1219 1 :=
  Fast.Band.valid (r:=24) (k:=40) (s:=2) (by decide +kernel)
theorem rows1220 : Fast.Chunk cfg 1220 1 :=
  Fast.Band.valid (r:=24) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
