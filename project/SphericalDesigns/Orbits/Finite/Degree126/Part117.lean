import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows351 : Fast.Chunk cfg 351 1 :=
  Fast.Band.valid (r:=2) (k:=106) (s:=1) (by decide +kernel)
theorem rows352 : Fast.Chunk cfg 352 1 :=
  Fast.Band.valid (r:=2) (k:=107) (s:=1) (by decide +kernel)
theorem rows353 : Fast.Chunk cfg 353 1 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
