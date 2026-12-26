import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 1 :=
  Fast.Band.valid (r:=1) (k:=34) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 1 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 1 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
