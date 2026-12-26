import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows903 : Fast.Chunk cfg 903 1 :=
  Fast.Band.valid (r:=7) (k:=71) (s:=1) (by decide +kernel)
theorem rows904 : Fast.Chunk cfg 904 1 :=
  Fast.Band.valid (r:=7) (k:=72) (s:=1) (by decide +kernel)
theorem rows905 : Fast.Chunk cfg 905 1 :=
  Fast.Band.valid (r:=7) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
