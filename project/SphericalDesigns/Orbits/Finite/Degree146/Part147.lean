import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows441 : Fast.Chunk cfg 441 1 :=
  Fast.Band.valid (r:=3) (k:=25) (s:=1) (by decide +kernel)
theorem rows442 : Fast.Chunk cfg 442 1 :=
  Fast.Band.valid (r:=3) (k:=26) (s:=1) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 1 :=
  Fast.Band.valid (r:=3) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
