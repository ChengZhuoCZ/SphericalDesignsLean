import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows383 : Fast.Chunk cfg 383 5 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 5 :=
  Fast.Band.valid (r:=6) (k:=5) (s:=1) (by decide +kernel)
theorem rows393 : Fast.Chunk cfg 393 5 :=
  Fast.Band.valid (r:=6) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
