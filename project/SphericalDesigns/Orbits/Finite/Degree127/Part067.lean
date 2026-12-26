import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows401 : Fast.Chunk cfg 401 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=2) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=2) (by decide +kernel)
theorem rows405 : Fast.Chunk cfg 405 2 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
