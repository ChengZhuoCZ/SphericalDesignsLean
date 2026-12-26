import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 2 :=
  Fast.Band.valid (r:=0) (k:=55) (s:=1) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 2 :=
  Fast.Band.valid (r:=0) (k:=57) (s:=1) (by decide +kernel)
theorem rows58 : Fast.Chunk cfg 58 2 :=
  Fast.Band.valid (r:=0) (k:=59) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
