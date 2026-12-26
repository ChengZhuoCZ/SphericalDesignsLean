import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows576 : Fast.Chunk cfg 576 1 :=
  Fast.Band.valid (r:=10) (k:=34) (s:=2) (by decide +kernel)
theorem rows577 : Fast.Chunk cfg 577 1 :=
  Fast.Band.valid (r:=10) (k:=36) (s:=2) (by decide +kernel)
theorem rows578 : Fast.Chunk cfg 578 1 :=
  Fast.Band.valid (r:=10) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
