import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows430 : Fast.Chunk cfg 430 1 :=
  Fast.Band.valid (r:=11) (k:=48) (s:=2) (by decide +kernel)
theorem rows431 : Fast.Chunk cfg 431 3 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 3 :=
  Fast.Band.valid (r:=12) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
