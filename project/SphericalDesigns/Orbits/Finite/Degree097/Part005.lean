import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 3 :=
  Fast.Band.valid (r:=0) (k:=92) (s:=2) (by decide +kernel)
theorem rows48 : Fast.Chunk cfg 48 3 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows51 : Fast.Chunk cfg 51 3 :=
  Fast.Band.valid (r:=1) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
