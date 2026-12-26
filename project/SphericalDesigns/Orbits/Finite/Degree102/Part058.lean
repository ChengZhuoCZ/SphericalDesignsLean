import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows346 : Fast.Chunk cfg 346 2 :=
  Fast.Band.valid (r:=3) (k:=62) (s:=1) (by decide +kernel)
theorem rows348 : Fast.Chunk cfg 348 2 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=1) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 2 :=
  Fast.Band.valid (r:=3) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
