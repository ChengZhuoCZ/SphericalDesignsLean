import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 2 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=1) (by decide +kernel)
theorem rows469 : Fast.Chunk cfg 469 2 :=
  Fast.Band.valid (r:=4) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
