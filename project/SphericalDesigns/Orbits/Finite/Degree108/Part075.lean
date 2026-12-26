import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows446 : Fast.Chunk cfg 446 2 :=
  Fast.Band.valid (r:=5) (k:=2) (s:=1) (by decide +kernel)
theorem rows448 : Fast.Chunk cfg 448 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=1) (by decide +kernel)
theorem rows450 : Fast.Chunk cfg 450 2 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
