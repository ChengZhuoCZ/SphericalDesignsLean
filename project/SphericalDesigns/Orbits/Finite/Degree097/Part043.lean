import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows380 : Fast.Chunk cfg 380 3 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 3 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 3 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
