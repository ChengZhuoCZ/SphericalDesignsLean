import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows388 : Fast.Chunk cfg 388 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows394 : Fast.Chunk cfg 394 3 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
