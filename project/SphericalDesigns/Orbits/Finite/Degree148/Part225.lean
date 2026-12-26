import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows675 : Fast.Chunk cfg 675 1 :=
  Fast.Band.valid (r:=5) (k:=31) (s:=1) (by decide +kernel)
theorem rows676 : Fast.Chunk cfg 676 1 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)
theorem rows677 : Fast.Chunk cfg 677 1 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
