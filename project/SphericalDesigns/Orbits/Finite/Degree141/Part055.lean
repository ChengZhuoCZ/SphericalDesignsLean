import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows165 : Fast.Chunk cfg 165 1 :=
  Fast.Band.valid (r:=2) (k:=52) (s:=2) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 1 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=2) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 1 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
