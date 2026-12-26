import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows503 : Fast.Chunk cfg 503 2 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows505 : Fast.Chunk cfg 505 2 :=
  Fast.Band.valid (r:=12) (k:=4) (s:=2) (by decide +kernel)
theorem rows507 : Fast.Chunk cfg 507 2 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
