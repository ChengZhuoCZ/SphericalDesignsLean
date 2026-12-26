import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 3 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)
theorem rows57 : Fast.Chunk cfg 57 3 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=2) (by decide +kernel)
theorem rows60 : Fast.Chunk cfg 60 3 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
