import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows604 : Fast.Chunk cfg 604 2 :=
  Fast.Band.valid (r:=15) (k:=40) (s:=2) (by decide +kernel)
theorem rows606 : Fast.Chunk cfg 606 1 :=
  Fast.Band.valid (r:=15) (k:=44) (s:=2) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 2 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
