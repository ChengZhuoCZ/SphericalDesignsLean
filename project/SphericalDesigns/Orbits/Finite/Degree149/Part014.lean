import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 2 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows86 : Fast.Chunk cfg 86 2 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
