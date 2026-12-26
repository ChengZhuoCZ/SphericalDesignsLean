import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 2 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 2 :=
  Fast.Band.valid (r:=8) (k:=52) (s:=2) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 2 :=
  Fast.Band.valid (r:=8) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
