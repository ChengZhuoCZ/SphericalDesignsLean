import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows186 : Fast.Chunk cfg 186 2 :=
  Fast.Band.valid (r:=1) (k:=68) (s:=1) (by decide +kernel)
theorem rows188 : Fast.Chunk cfg 188 2 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=1) (by decide +kernel)
theorem rows190 : Fast.Chunk cfg 190 2 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
