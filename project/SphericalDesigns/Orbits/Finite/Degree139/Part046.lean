import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows273 : Fast.Chunk cfg 273 2 :=
  Fast.Band.valid (r:=4) (k:=48) (s:=2) (by decide +kernel)
theorem rows275 : Fast.Chunk cfg 275 2 :=
  Fast.Band.valid (r:=4) (k:=52) (s:=2) (by decide +kernel)
theorem rows277 : Fast.Chunk cfg 277 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
