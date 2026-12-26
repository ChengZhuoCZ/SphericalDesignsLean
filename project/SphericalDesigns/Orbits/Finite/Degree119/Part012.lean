import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows142 : Fast.Chunk cfg 142 4 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 4 :=
  Fast.Band.valid (r:=2) (k:=64) (s:=2) (by decide +kernel)
theorem rows150 : Fast.Chunk cfg 150 4 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
