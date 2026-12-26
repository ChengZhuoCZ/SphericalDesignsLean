import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows524 : Fast.Chunk cfg 524 2 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 2 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)
theorem rows528 : Fast.Chunk cfg 528 2 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
