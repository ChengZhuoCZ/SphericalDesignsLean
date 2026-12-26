import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows345 : Fast.Chunk cfg 345 1 :=
  Fast.Band.valid (r:=2) (k:=100) (s:=1) (by decide +kernel)
theorem rows346 : Fast.Chunk cfg 346 1 :=
  Fast.Band.valid (r:=2) (k:=101) (s:=1) (by decide +kernel)
theorem rows347 : Fast.Chunk cfg 347 1 :=
  Fast.Band.valid (r:=2) (k:=102) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
