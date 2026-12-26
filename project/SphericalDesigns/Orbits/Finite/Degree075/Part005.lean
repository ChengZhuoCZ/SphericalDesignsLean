import SphericalDesigns.Orbits.Finite.Degree075.Inputs

namespace SphericalDesigns.Orbits.Degree075
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows167 : Fast.Chunk cfg 167 14 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 10 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows191 : Fast.Chunk cfg 191 6 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree075
