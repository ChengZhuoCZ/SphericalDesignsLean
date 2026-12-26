import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows186 : Fast.Chunk cfg 186 1 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=1) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 1 :=
  Fast.Band.valid (r:=1) (k:=39) (s:=1) (by decide +kernel)
theorem rows188 : Fast.Chunk cfg 188 1 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
