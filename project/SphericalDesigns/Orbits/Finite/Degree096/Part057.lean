import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows509 : Fast.Chunk cfg 509 1 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=1) (by decide +kernel)
theorem rows510 : Fast.Chunk cfg 510 3 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows513 : Fast.Chunk cfg 513 3 :=
  Fast.Band.valid (r:=7) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
