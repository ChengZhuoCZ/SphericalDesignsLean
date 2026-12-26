import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows609 : Fast.Chunk cfg 609 1 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=1) (by decide +kernel)
theorem rows610 : Fast.Chunk cfg 610 1 :=
  Fast.Band.valid (r:=6) (k:=29) (s:=1) (by decide +kernel)
theorem rows611 : Fast.Chunk cfg 611 1 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
