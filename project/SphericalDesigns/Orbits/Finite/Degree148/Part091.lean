import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows273 : Fast.Chunk cfg 273 1 :=
  Fast.Band.valid (r:=1) (k:=125) (s:=1) (by decide +kernel)
theorem rows274 : Fast.Chunk cfg 274 1 :=
  Fast.Band.valid (r:=1) (k:=126) (s:=1) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 1 :=
  Fast.Band.valid (r:=1) (k:=127) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
