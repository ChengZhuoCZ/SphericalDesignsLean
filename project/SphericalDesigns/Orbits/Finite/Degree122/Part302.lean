import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows906 : Fast.Chunk cfg 906 1 :=
  Fast.Band.valid (r:=10) (k:=37) (s:=1) (by decide +kernel)
theorem rows907 : Fast.Chunk cfg 907 1 :=
  Fast.Band.valid (r:=10) (k:=38) (s:=1) (by decide +kernel)
theorem rows908 : Fast.Chunk cfg 908 1 :=
  Fast.Band.valid (r:=10) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
