import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows437 : Fast.Chunk cfg 437 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)
theorem rows439 : Fast.Chunk cfg 439 2 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=2) (by decide +kernel)
theorem rows441 : Fast.Chunk cfg 441 2 :=
  Fast.Band.valid (r:=9) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
