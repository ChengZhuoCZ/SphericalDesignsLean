import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows427 : Fast.Chunk cfg 427 4 :=
  Fast.Band.valid (r:=7) (k:=15) (s:=1) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 5 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows436 : Fast.Chunk cfg 436 4 :=
  Fast.Band.valid (r:=8) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
