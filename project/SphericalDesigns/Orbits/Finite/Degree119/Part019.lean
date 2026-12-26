import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 4 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)
theorem rows225 : Fast.Chunk cfg 225 4 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=2) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 4 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
