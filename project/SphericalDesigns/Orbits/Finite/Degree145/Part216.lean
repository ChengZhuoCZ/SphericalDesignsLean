import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows648 : Fast.Chunk cfg 648 1 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=2) (by decide +kernel)
theorem rows649 : Fast.Chunk cfg 649 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=2) (by decide +kernel)
theorem rows650 : Fast.Chunk cfg 650 1 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145
