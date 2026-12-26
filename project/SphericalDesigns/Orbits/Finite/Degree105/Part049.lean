import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows289 : Fast.Chunk cfg 289 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=2) (by decide +kernel)
theorem rows291 : Fast.Chunk cfg 291 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 2 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
