import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows448 : Fast.Chunk cfg 448 1 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=2) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 3 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows452 : Fast.Chunk cfg 452 2 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
