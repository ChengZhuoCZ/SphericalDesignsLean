import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows70 : Fast.Chunk cfg 70 3 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)
theorem rows73 : Fast.Chunk cfg 73 3 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=2) (by decide +kernel)
theorem rows76 : Fast.Chunk cfg 76 3 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
