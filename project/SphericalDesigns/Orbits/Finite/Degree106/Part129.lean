import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows763 : Fast.Chunk cfg 763 2 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=1) (by decide +kernel)
theorem rows765 : Fast.Chunk cfg 765 1 :=
  Fast.Band.valid (r:=12) (k:=10) (s:=1) (by decide +kernel)
theorem rows766 : Fast.Chunk cfg 766 2 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
