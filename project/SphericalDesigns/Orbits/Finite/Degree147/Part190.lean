import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows570 : Fast.Chunk cfg 570 1 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=2) (by decide +kernel)
theorem rows571 : Fast.Chunk cfg 571 1 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 1 :=
  Fast.Band.valid (r:=10) (k:=26) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
