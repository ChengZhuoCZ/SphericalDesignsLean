import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 2 :=
  Fast.Band.valid (r:=1) (k:=4) (s:=2) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 2 :=
  Fast.Band.valid (r:=1) (k:=8) (s:=2) (by decide +kernel)
theorem rows58 : Fast.Chunk cfg 58 2 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
