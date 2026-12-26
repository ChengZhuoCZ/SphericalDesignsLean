import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows330 : Fast.Chunk cfg 330 1 :=
  Fast.Band.valid (r:=2) (k:=39) (s:=1) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 1 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=1) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 1 :=
  Fast.Band.valid (r:=2) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
