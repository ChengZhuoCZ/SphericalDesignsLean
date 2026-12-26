import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows220 : Fast.Chunk cfg 220 4 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=2) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 7 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows231 : Fast.Chunk cfg 231 7 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
