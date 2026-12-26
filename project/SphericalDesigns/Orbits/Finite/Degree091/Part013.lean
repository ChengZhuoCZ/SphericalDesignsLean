import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows251 : Fast.Chunk cfg 251 4 :=
  Fast.Band.valid (r:=7) (k:=28) (s:=2) (by decide +kernel)
theorem rows255 : Fast.Chunk cfg 255 7 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows262 : Fast.Chunk cfg 262 7 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
