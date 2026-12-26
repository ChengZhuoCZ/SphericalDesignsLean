import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows524 : Fast.Chunk cfg 524 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 2 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)
theorem rows528 : Fast.Chunk cfg 528 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112
