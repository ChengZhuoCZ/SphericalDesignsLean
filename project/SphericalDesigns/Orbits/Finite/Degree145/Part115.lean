import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows345 : Fast.Chunk cfg 345 1 :=
  Fast.Band.valid (r:=5) (k:=2) (s:=2) (by decide +kernel)
theorem rows346 : Fast.Chunk cfg 346 1 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)
theorem rows347 : Fast.Chunk cfg 347 1 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
