import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows748 : Fast.Chunk cfg 748 2 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=1) (by decide +kernel)
theorem rows750 : Fast.Chunk cfg 750 2 :=
  Fast.Band.valid (r:=9) (k:=22) (s:=1) (by decide +kernel)
theorem rows752 : Fast.Chunk cfg 752 2 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
