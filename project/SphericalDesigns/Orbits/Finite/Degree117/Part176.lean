import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows528 : Fast.Chunk cfg 528 1 :=
  Fast.Band.valid (r:=10) (k:=58) (s:=2) (by decide +kernel)
theorem rows529 : Fast.Chunk cfg 529 1 :=
  Fast.Band.valid (r:=10) (k:=60) (s:=2) (by decide +kernel)
theorem rows530 : Fast.Chunk cfg 530 1 :=
  Fast.Band.valid (r:=10) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
