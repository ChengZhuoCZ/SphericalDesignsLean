import SphericalDesigns.Orbits.Finite.Degree075.Inputs

namespace SphericalDesigns.Orbits.Degree075
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows101 : Fast.Chunk cfg 101 14 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 12 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=2) (by decide +kernel)
theorem rows127 : Fast.Chunk cfg 127 14 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree075
