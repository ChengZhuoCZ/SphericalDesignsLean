import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows700 : Fast.Chunk cfg 700 2 :=
  Fast.Band.valid (r:=21) (k:=16) (s:=2) (by decide +kernel)
theorem rows702 : Fast.Chunk cfg 702 1 :=
  Fast.Band.valid (r:=21) (k:=20) (s:=2) (by decide +kernel)
theorem rows703 : Fast.Chunk cfg 703 2 :=
  Fast.Band.valid (r:=22) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
