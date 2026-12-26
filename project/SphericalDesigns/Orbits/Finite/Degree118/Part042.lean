import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows251 : Fast.Chunk cfg 251 2 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 2 :=
  Fast.Band.valid (r:=2) (k:=26) (s:=1) (by decide +kernel)
theorem rows255 : Fast.Chunk cfg 255 2 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
