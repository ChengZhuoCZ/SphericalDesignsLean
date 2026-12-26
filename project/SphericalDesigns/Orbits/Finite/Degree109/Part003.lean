import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 5 :=
  Fast.Band.valid (r:=0) (k:=92) (s:=2) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 4 :=
  Fast.Band.valid (r:=0) (k:=102) (s:=2) (by decide +kernel)
theorem rows54 : Fast.Chunk cfg 54 5 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109
