import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows48 : Fast.Chunk cfg 48 4 :=
  Fast.Band.valid (r:=0) (k:=98) (s:=2) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 4 :=
  Fast.Band.valid (r:=0) (k:=106) (s:=2) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 1 :=
  Fast.Band.valid (r:=0) (k:=114) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
