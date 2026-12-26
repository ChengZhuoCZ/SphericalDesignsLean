import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows81 : Fast.Chunk cfg 81 3 :=
  Fast.Band.valid (r:=0) (k:=82) (s:=1) (by decide +kernel)
theorem rows84 : Fast.Chunk cfg 84 3 :=
  Fast.Band.valid (r:=0) (k:=85) (s:=1) (by decide +kernel)
theorem rows87 : Fast.Chunk cfg 87 3 :=
  Fast.Band.valid (r:=0) (k:=88) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
