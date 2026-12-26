import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 1 :=
  Fast.Band.valid (r:=7) (k:=58) (s:=2) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 1 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 1 :=
  Fast.Band.valid (r:=7) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
