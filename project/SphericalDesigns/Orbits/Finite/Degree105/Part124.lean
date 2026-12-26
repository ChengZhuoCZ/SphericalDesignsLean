import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows721 : Fast.Chunk cfg 721 2 :=
  Fast.Band.valid (r:=24) (k:=4) (s:=2) (by decide +kernel)
theorem rows723 : Fast.Chunk cfg 723 1 :=
  Fast.Band.valid (r:=24) (k:=8) (s:=2) (by decide +kernel)
theorem rows724 : Fast.Chunk cfg 724 2 :=
  Fast.Band.valid (r:=25) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
