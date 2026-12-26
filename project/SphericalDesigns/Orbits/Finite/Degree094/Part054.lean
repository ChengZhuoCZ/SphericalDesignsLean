import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows479 : Fast.Chunk cfg 479 3 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)
theorem rows482 : Fast.Chunk cfg 482 3 :=
  Fast.Band.valid (r:=6) (k:=33) (s:=1) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
