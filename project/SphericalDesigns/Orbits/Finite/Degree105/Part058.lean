import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows342 : Fast.Chunk cfg 342 2 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=2) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 2 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=2) (by decide +kernel)
theorem rows346 : Fast.Chunk cfg 346 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
