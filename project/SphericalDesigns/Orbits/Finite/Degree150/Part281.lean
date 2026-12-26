import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows843 : Fast.Chunk cfg 843 1 :=
  Fast.Band.valid (r:=6) (k:=88) (s:=1) (by decide +kernel)
theorem rows844 : Fast.Chunk cfg 844 1 :=
  Fast.Band.valid (r:=6) (k:=89) (s:=1) (by decide +kernel)
theorem rows845 : Fast.Chunk cfg 845 1 :=
  Fast.Band.valid (r:=6) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
