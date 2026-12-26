import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows606 : Fast.Chunk cfg 606 2 :=
  Fast.Band.valid (r:=13) (k:=44) (s:=2) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 2 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)
theorem rows610 : Fast.Chunk cfg 610 2 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
