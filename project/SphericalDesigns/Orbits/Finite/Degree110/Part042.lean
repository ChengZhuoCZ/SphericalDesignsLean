import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows251 : Fast.Chunk cfg 251 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=1) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 2 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows255 : Fast.Chunk cfg 255 2 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
