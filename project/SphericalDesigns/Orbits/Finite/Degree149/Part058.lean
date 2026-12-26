import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows346 : Fast.Chunk cfg 346 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=2) (by decide +kernel)
theorem rows348 : Fast.Chunk cfg 348 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 2 :=
  Fast.Band.valid (r:=5) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
