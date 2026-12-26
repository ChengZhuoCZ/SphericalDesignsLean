import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows441 : Fast.Chunk cfg 441 1 :=
  Fast.Band.valid (r:=3) (k:=79) (s:=1) (by decide +kernel)
theorem rows442 : Fast.Chunk cfg 442 1 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 1 :=
  Fast.Band.valid (r:=3) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
