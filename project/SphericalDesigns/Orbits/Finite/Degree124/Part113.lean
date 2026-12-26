import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows339 : Fast.Chunk cfg 339 1 :=
  Fast.Band.valid (r:=2) (k:=98) (s:=1) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 1 :=
  Fast.Band.valid (r:=2) (k:=99) (s:=1) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 1 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
