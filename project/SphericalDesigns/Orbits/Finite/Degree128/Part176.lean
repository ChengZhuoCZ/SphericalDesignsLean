import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows528 : Fast.Chunk cfg 528 1 :=
  Fast.Band.valid (r:=4) (k:=73) (s:=1) (by decide +kernel)
theorem rows529 : Fast.Chunk cfg 529 1 :=
  Fast.Band.valid (r:=4) (k:=74) (s:=1) (by decide +kernel)
theorem rows530 : Fast.Chunk cfg 530 1 :=
  Fast.Band.valid (r:=4) (k:=75) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
