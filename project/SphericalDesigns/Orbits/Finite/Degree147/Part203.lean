import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows609 : Fast.Chunk cfg 609 1 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=2) (by decide +kernel)
theorem rows610 : Fast.Chunk cfg 610 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=2) (by decide +kernel)
theorem rows611 : Fast.Chunk cfg 611 1 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
