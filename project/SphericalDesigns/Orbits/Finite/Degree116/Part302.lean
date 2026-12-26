import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows906 : Fast.Chunk cfg 906 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=1) (by decide +kernel)
theorem rows907 : Fast.Chunk cfg 907 1 :=
  Fast.Band.valid (r:=13) (k:=11) (s:=1) (by decide +kernel)
theorem rows908 : Fast.Chunk cfg 908 1 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
