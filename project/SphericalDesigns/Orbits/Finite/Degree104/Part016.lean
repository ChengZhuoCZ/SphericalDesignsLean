import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows96 : Fast.Chunk cfg 96 2 :=
  Fast.Band.valid (r:=0) (k:=97) (s:=1) (by decide +kernel)
theorem rows98 : Fast.Chunk cfg 98 2 :=
  Fast.Band.valid (r:=0) (k:=99) (s:=1) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 2 :=
  Fast.Band.valid (r:=0) (k:=101) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
