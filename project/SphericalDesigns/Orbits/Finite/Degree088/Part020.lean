import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows295 : Fast.Chunk cfg 295 5 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows300 : Fast.Chunk cfg 300 5 :=
  Fast.Band.valid (r:=4) (k:=5) (s:=1) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 5 :=
  Fast.Band.valid (r:=4) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
