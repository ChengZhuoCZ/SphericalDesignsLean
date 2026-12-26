import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows906 : Fast.Chunk cfg 906 1 :=
  Fast.Band.valid (r:=8) (k:=35) (s:=1) (by decide +kernel)
theorem rows907 : Fast.Chunk cfg 907 1 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)
theorem rows908 : Fast.Chunk cfg 908 1 :=
  Fast.Band.valid (r:=8) (k:=37) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
