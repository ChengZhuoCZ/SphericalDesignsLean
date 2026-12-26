import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows548 : Fast.Chunk cfg 548 2 :=
  Fast.Band.valid (r:=5) (k:=54) (s:=1) (by decide +kernel)
theorem rows550 : Fast.Chunk cfg 550 2 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=1) (by decide +kernel)
theorem rows552 : Fast.Chunk cfg 552 2 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
