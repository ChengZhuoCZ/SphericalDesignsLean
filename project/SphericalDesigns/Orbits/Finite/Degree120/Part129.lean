import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows765 : Fast.Chunk cfg 765 2 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows767 : Fast.Chunk cfg 767 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows769 : Fast.Chunk cfg 769 2 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
