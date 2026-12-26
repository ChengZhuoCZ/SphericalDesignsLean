import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows413 : Fast.Chunk cfg 413 2 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=2) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 2 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
