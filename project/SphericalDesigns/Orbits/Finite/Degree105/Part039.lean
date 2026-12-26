import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows231 : Fast.Chunk cfg 231 2 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=2) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 2 :=
  Fast.Band.valid (r:=4) (k:=68) (s:=2) (by decide +kernel)
theorem rows235 : Fast.Chunk cfg 235 2 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
