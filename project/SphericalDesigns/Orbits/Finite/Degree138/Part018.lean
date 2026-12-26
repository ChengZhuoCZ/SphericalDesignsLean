import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 1 :=
  Fast.Band.valid (r:=0) (k:=55) (s:=1) (by decide +kernel)
theorem rows55 : Fast.Chunk cfg 55 1 :=
  Fast.Band.valid (r:=0) (k:=56) (s:=1) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 1 :=
  Fast.Band.valid (r:=0) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
