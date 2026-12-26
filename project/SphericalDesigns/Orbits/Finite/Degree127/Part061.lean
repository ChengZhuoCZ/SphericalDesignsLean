import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows365 : Fast.Chunk cfg 365 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=2) (by decide +kernel)
theorem rows367 : Fast.Chunk cfg 367 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows369 : Fast.Chunk cfg 369 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
