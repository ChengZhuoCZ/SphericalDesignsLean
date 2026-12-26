import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows282 : Fast.Chunk cfg 282 1 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=2) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 1 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)
theorem rows284 : Fast.Chunk cfg 284 1 :=
  Fast.Band.valid (r:=4) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
