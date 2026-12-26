import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows503 : Fast.Chunk cfg 503 2 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=2) (by decide +kernel)
theorem rows505 : Fast.Chunk cfg 505 2 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows507 : Fast.Chunk cfg 507 2 :=
  Fast.Band.valid (r:=11) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
