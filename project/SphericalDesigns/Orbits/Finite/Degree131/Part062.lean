import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows371 : Fast.Chunk cfg 371 2 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)
theorem rows373 : Fast.Chunk cfg 373 2 :=
  Fast.Band.valid (r:=6) (k:=76) (s:=2) (by decide +kernel)
theorem rows375 : Fast.Chunk cfg 375 2 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
