import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows512 : Fast.Chunk cfg 512 2 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=1) (by decide +kernel)
theorem rows514 : Fast.Chunk cfg 514 2 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=1) (by decide +kernel)
theorem rows516 : Fast.Chunk cfg 516 2 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
