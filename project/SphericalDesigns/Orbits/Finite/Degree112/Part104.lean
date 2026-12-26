import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows619 : Fast.Chunk cfg 619 2 :=
  Fast.Band.valid (r:=6) (k:=62) (s:=1) (by decide +kernel)
theorem rows621 : Fast.Chunk cfg 621 1 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=1) (by decide +kernel)
theorem rows622 : Fast.Chunk cfg 622 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
