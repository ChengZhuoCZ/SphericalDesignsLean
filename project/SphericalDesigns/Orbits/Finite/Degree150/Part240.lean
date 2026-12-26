import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows720 : Fast.Chunk cfg 720 1 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=1) (by decide +kernel)
theorem rows721 : Fast.Chunk cfg 721 1 :=
  Fast.Band.valid (r:=5) (k:=67) (s:=1) (by decide +kernel)
theorem rows722 : Fast.Chunk cfg 722 1 :=
  Fast.Band.valid (r:=5) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
