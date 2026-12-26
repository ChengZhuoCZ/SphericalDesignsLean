import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows548 : Fast.Chunk cfg 548 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=1) (by decide +kernel)
theorem rows550 : Fast.Chunk cfg 550 2 :=
  Fast.Band.valid (r:=5) (k:=46) (s:=1) (by decide +kernel)
theorem rows552 : Fast.Chunk cfg 552 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
