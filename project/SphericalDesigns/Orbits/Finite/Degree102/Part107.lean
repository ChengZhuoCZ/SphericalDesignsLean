import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows635 : Fast.Chunk cfg 635 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=1) (by decide +kernel)
theorem rows638 : Fast.Chunk cfg 638 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
