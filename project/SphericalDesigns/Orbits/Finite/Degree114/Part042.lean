import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows251 : Fast.Chunk cfg 251 2 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 2 :=
  Fast.Band.valid (r:=2) (k:=32) (s:=1) (by decide +kernel)
theorem rows255 : Fast.Chunk cfg 255 2 :=
  Fast.Band.valid (r:=2) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
