import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows609 : Fast.Chunk cfg 609 1 :=
  Fast.Band.valid (r:=12) (k:=68) (s:=2) (by decide +kernel)
theorem rows610 : Fast.Chunk cfg 610 1 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows611 : Fast.Chunk cfg 611 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
