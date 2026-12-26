import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows906 : Fast.Chunk cfg 906 1 :=
  Fast.Band.valid (r:=15) (k:=44) (s:=2) (by decide +kernel)
theorem rows907 : Fast.Chunk cfg 907 1 :=
  Fast.Band.valid (r:=15) (k:=46) (s:=2) (by decide +kernel)
theorem rows908 : Fast.Chunk cfg 908 1 :=
  Fast.Band.valid (r:=15) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
