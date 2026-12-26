import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows437 : Fast.Chunk cfg 437 2 :=
  Fast.Band.valid (r:=7) (k:=25) (s:=1) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 5 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows444 : Fast.Chunk cfg 444 5 :=
  Fast.Band.valid (r:=8) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
