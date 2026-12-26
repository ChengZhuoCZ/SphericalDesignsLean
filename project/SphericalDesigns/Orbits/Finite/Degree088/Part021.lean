import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows310 : Fast.Chunk cfg 310 5 :=
  Fast.Band.valid (r:=4) (k:=15) (s:=1) (by decide +kernel)
theorem rows315 : Fast.Chunk cfg 315 5 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 5 :=
  Fast.Band.valid (r:=4) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
