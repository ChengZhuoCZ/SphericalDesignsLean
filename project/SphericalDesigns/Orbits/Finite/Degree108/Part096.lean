import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows570 : Fast.Chunk cfg 570 2 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)
theorem rows574 : Fast.Chunk cfg 574 2 :=
  Fast.Band.valid (r:=7) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
