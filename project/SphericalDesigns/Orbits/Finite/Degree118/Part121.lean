import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows718 : Fast.Chunk cfg 718 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=1) (by decide +kernel)
theorem rows720 : Fast.Chunk cfg 720 2 :=
  Fast.Band.valid (r:=9) (k:=10) (s:=1) (by decide +kernel)
theorem rows722 : Fast.Chunk cfg 722 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
