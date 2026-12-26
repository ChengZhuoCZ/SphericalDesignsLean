import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows576 : Fast.Chunk cfg 576 2 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=1) (by decide +kernel)
theorem rows578 : Fast.Chunk cfg 578 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows580 : Fast.Chunk cfg 580 2 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110
