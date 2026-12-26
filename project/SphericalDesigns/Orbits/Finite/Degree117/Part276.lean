import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows828 : Fast.Chunk cfg 828 1 :=
  Fast.Band.valid (r:=21) (k:=20) (s:=2) (by decide +kernel)
theorem rows829 : Fast.Chunk cfg 829 1 :=
  Fast.Band.valid (r:=21) (k:=22) (s:=2) (by decide +kernel)
theorem rows830 : Fast.Chunk cfg 830 1 :=
  Fast.Band.valid (r:=21) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
