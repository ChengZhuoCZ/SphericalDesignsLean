import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows636 : Fast.Chunk cfg 636 1 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 1 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)
theorem rows638 : Fast.Chunk cfg 638 1 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
