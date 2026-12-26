import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows591 : Fast.Chunk cfg 591 1 :=
  Fast.Band.valid (r:=10) (k:=64) (s:=2) (by decide +kernel)
theorem rows592 : Fast.Chunk cfg 592 1 :=
  Fast.Band.valid (r:=10) (k:=66) (s:=2) (by decide +kernel)
theorem rows593 : Fast.Chunk cfg 593 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
