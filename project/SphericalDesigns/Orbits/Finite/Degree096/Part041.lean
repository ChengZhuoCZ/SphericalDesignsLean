import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows366 : Fast.Chunk cfg 366 3 :=
  Fast.Band.valid (r:=4) (k:=27) (s:=1) (by decide +kernel)
theorem rows369 : Fast.Chunk cfg 369 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows372 : Fast.Chunk cfg 372 3 :=
  Fast.Band.valid (r:=4) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
