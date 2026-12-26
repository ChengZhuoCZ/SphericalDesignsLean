import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows723 : Fast.Chunk cfg 723 1 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=2) (by decide +kernel)
theorem rows724 : Fast.Chunk cfg 724 1 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=2) (by decide +kernel)
theorem rows725 : Fast.Chunk cfg 725 1 :=
  Fast.Band.valid (r:=13) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
