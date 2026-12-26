import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows840 : Fast.Chunk cfg 840 1 :=
  Fast.Band.valid (r:=16) (k:=18) (s:=2) (by decide +kernel)
theorem rows841 : Fast.Chunk cfg 841 1 :=
  Fast.Band.valid (r:=16) (k:=20) (s:=2) (by decide +kernel)
theorem rows842 : Fast.Chunk cfg 842 1 :=
  Fast.Band.valid (r:=16) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
