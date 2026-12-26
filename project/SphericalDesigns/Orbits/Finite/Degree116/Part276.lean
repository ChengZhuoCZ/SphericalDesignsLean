import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows828 : Fast.Chunk cfg 828 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)
theorem rows829 : Fast.Chunk cfg 829 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)
theorem rows830 : Fast.Chunk cfg 830 1 :=
  Fast.Band.valid (r:=10) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
