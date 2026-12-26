import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows699 : Fast.Chunk cfg 699 1 :=
  Fast.Band.valid (r:=14) (k:=14) (s:=2) (by decide +kernel)
theorem rows700 : Fast.Chunk cfg 700 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=2) (by decide +kernel)
theorem rows701 : Fast.Chunk cfg 701 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
