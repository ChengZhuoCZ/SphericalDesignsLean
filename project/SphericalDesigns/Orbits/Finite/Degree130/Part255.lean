import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows765 : Fast.Chunk cfg 765 1 :=
  Fast.Band.valid (r:=7) (k:=59) (s:=1) (by decide +kernel)
theorem rows766 : Fast.Chunk cfg 766 1 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=1) (by decide +kernel)
theorem rows767 : Fast.Chunk cfg 767 1 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
