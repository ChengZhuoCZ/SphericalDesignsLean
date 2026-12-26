import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows456 : Fast.Chunk cfg 456 1 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=1) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 1 :=
  Fast.Band.valid (r:=3) (k:=41) (s:=1) (by decide +kernel)
theorem rows458 : Fast.Chunk cfg 458 1 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
