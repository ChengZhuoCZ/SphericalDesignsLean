import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows339 : Fast.Chunk cfg 339 1 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=1) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 1 :=
  Fast.Band.valid (r:=2) (k:=55) (s:=1) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 1 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
