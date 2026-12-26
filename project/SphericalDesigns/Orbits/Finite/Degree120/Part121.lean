import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows719 : Fast.Chunk cfg 719 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)
theorem rows721 : Fast.Chunk cfg 721 2 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows723 : Fast.Chunk cfg 723 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
