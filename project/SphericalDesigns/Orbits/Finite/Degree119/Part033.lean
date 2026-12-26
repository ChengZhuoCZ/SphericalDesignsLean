import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows382 : Fast.Chunk cfg 382 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=2) (by decide +kernel)
theorem rows384 : Fast.Chunk cfg 384 4 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 1 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
