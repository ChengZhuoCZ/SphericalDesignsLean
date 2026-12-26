import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows600 : Fast.Chunk cfg 600 2 :=
  Fast.Band.valid (r:=7) (k:=34) (s:=1) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 2 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 2 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
