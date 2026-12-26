import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows255 : Fast.Chunk cfg 255 1 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=1) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 1 :=
  Fast.Band.valid (r:=2) (k:=11) (s:=1) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 1 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
