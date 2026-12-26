import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows382 : Fast.Chunk cfg 382 2 :=
  Fast.Band.valid (r:=6) (k:=16) (s:=2) (by decide +kernel)
theorem rows384 : Fast.Chunk cfg 384 2 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 2 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
