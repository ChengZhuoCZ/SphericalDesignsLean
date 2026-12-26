import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows344 : Fast.Chunk cfg 344 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows346 : Fast.Chunk cfg 346 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=2) (by decide +kernel)
theorem rows348 : Fast.Chunk cfg 348 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
