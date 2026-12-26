import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows84 : Fast.Chunk cfg 84 2 :=
  Fast.Band.valid (r:=0) (k:=85) (s:=1) (by decide +kernel)
theorem rows86 : Fast.Chunk cfg 86 2 :=
  Fast.Band.valid (r:=0) (k:=87) (s:=1) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 2 :=
  Fast.Band.valid (r:=0) (k:=89) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
