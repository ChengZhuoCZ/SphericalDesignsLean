import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows969 : Fast.Chunk cfg 969 1 :=
  Fast.Band.valid (r:=11) (k:=13) (s:=1) (by decide +kernel)
theorem rows970 : Fast.Chunk cfg 970 1 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=1) (by decide +kernel)
theorem rows971 : Fast.Chunk cfg 971 1 :=
  Fast.Band.valid (r:=11) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
