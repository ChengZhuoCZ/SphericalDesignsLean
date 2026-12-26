import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows479 : Fast.Chunk cfg 479 3 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=1) (by decide +kernel)
theorem rows482 : Fast.Chunk cfg 482 3 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows485 : Fast.Chunk cfg 485 3 :=
  Fast.Band.valid (r:=7) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
