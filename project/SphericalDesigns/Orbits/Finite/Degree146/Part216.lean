import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows648 : Fast.Chunk cfg 648 1 :=
  Fast.Band.valid (r:=4) (k:=109) (s:=1) (by decide +kernel)
theorem rows649 : Fast.Chunk cfg 649 1 :=
  Fast.Band.valid (r:=4) (k:=110) (s:=1) (by decide +kernel)
theorem rows650 : Fast.Chunk cfg 650 1 :=
  Fast.Band.valid (r:=4) (k:=111) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
