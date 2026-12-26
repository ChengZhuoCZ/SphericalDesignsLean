import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 5 :=
  Fast.Band.valid (r:=0) (k:=92) (s:=2) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 1 :=
  Fast.Band.valid (r:=0) (k:=102) (s:=2) (by decide +kernel)
theorem rows51 : Fast.Chunk cfg 51 5 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
