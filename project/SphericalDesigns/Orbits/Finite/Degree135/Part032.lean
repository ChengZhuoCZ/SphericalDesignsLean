import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows191 : Fast.Chunk cfg 191 2 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 2 :=
  Fast.Band.valid (r:=3) (k:=4) (s:=2) (by decide +kernel)
theorem rows195 : Fast.Chunk cfg 195 2 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135
