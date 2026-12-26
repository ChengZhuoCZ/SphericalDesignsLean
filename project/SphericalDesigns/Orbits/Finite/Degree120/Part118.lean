import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows701 : Fast.Chunk cfg 701 2 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)
theorem rows703 : Fast.Chunk cfg 703 2 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)
theorem rows705 : Fast.Chunk cfg 705 2 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
