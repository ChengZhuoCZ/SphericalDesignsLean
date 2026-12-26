import SphericalDesigns.Orbits.Finite.Degree098.Inputs

namespace SphericalDesigns.Orbits.Degree098
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows27 : Fast.Chunk cfg 27 3 :=
  Fast.Band.valid (r:=0) (k:=28) (s:=1) (by decide +kernel)
theorem rows30 : Fast.Chunk cfg 30 3 :=
  Fast.Band.valid (r:=0) (k:=31) (s:=1) (by decide +kernel)
theorem rows33 : Fast.Chunk cfg 33 3 :=
  Fast.Band.valid (r:=0) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree098
