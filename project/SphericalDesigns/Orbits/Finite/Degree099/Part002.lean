import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 7 :=
  Fast.Band.valid (r:=0) (k:=86) (s:=2) (by decide +kernel)
theorem rows49 : Fast.Chunk cfg 49 7 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 7 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
