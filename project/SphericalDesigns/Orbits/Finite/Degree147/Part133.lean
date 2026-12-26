import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows399 : Fast.Chunk cfg 399 1 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)
theorem rows400 : Fast.Chunk cfg 400 1 :=
  Fast.Band.valid (r:=6) (k:=34) (s:=2) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 1 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
