import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows165 : Fast.Chunk cfg 165 1 :=
  Fast.Band.valid (r:=1) (k:=35) (s:=1) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 1 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=1) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 1 :=
  Fast.Band.valid (r:=1) (k:=37) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
