import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows165 : Fast.Chunk cfg 165 1 :=
  Fast.Band.valid (r:=1) (k:=49) (s:=1) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 1 :=
  Fast.Band.valid (r:=1) (k:=50) (s:=1) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 1 :=
  Fast.Band.valid (r:=1) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
