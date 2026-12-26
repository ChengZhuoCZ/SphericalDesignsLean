import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows323 : Fast.Chunk cfg 323 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 2 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=2) (by decide +kernel)
theorem rows327 : Fast.Chunk cfg 327 2 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
