import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows383 : Fast.Chunk cfg 383 3 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=1) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 3 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 3 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
