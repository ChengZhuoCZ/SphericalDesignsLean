import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows391 : Fast.Chunk cfg 391 3 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=1) (by decide +kernel)
theorem rows394 : Fast.Chunk cfg 394 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 3 :=
  Fast.Band.valid (r:=5) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
