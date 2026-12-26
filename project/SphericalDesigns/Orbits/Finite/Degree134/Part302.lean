import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows906 : Fast.Chunk cfg 906 1 :=
  Fast.Band.valid (r:=8) (k:=51) (s:=1) (by decide +kernel)
theorem rows907 : Fast.Chunk cfg 907 1 :=
  Fast.Band.valid (r:=8) (k:=52) (s:=1) (by decide +kernel)
theorem rows908 : Fast.Chunk cfg 908 1 :=
  Fast.Band.valid (r:=8) (k:=53) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
