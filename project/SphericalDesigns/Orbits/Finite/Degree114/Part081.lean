import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 2 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=1) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 2 :=
  Fast.Band.valid (r:=4) (k:=74) (s:=1) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 2 :=
  Fast.Band.valid (r:=4) (k:=76) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
