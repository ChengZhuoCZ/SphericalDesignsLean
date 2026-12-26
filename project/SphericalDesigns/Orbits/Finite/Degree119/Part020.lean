import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows233 : Fast.Chunk cfg 233 4 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows237 : Fast.Chunk cfg 237 4 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 4 :=
  Fast.Band.valid (r:=4) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
