import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows975 : Fast.Chunk cfg 975 1 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=1) (by decide +kernel)
theorem rows976 : Fast.Chunk cfg 976 1 :=
  Fast.Band.valid (r:=8) (k:=25) (s:=1) (by decide +kernel)
theorem rows977 : Fast.Chunk cfg 977 1 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
