import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows651 : Fast.Chunk cfg 651 1 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=2) (by decide +kernel)
theorem rows652 : Fast.Chunk cfg 652 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)
theorem rows653 : Fast.Chunk cfg 653 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
