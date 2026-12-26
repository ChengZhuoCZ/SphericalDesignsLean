import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1218 : Fast.Chunk cfg 1218 1 :=
  Fast.Band.valid (r:=27) (k:=8) (s:=2) (by decide +kernel)
theorem rows1219 : Fast.Chunk cfg 1219 1 :=
  Fast.Band.valid (r:=27) (k:=10) (s:=2) (by decide +kernel)
theorem rows1220 : Fast.Chunk cfg 1220 1 :=
  Fast.Band.valid (r:=27) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
