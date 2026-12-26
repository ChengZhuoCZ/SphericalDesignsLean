import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows446 : Fast.Chunk cfg 446 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows448 : Fast.Chunk cfg 448 2 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)
theorem rows450 : Fast.Chunk cfg 450 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
