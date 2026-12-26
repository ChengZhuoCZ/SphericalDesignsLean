import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows445 : Fast.Chunk cfg 445 3 :=
  Fast.Band.valid (r:=5) (k:=51) (s:=1) (by decide +kernel)
theorem rows448 : Fast.Chunk cfg 448 1 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=1) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 3 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
