import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows274 : Fast.Chunk cfg 274 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 3 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=2) (by decide +kernel)
theorem rows280 : Fast.Chunk cfg 280 3 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
