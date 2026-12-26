import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows591 : Fast.Chunk cfg 591 1 :=
  Fast.Band.valid (r:=4) (k:=96) (s:=1) (by decide +kernel)
theorem rows592 : Fast.Chunk cfg 592 1 :=
  Fast.Band.valid (r:=4) (k:=97) (s:=1) (by decide +kernel)
theorem rows593 : Fast.Chunk cfg 593 1 :=
  Fast.Band.valid (r:=4) (k:=98) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
