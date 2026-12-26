import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows477 : Fast.Chunk cfg 477 1 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=2) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 1 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows479 : Fast.Chunk cfg 479 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
