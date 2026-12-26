import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows255 : Fast.Chunk cfg 255 1 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 1 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=2) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 1 :=
  Fast.Band.valid (r:=4) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
