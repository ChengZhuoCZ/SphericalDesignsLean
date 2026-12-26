import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows392 : Fast.Chunk cfg 392 2 :=
  Fast.Band.valid (r:=4) (k:=57) (s:=1) (by decide +kernel)
theorem rows394 : Fast.Chunk cfg 394 3 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 3 :=
  Fast.Band.valid (r:=5) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
