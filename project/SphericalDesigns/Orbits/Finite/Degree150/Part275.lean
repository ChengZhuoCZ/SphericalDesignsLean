import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows825 : Fast.Chunk cfg 825 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=1) (by decide +kernel)
theorem rows826 : Fast.Chunk cfg 826 1 :=
  Fast.Band.valid (r:=6) (k:=71) (s:=1) (by decide +kernel)
theorem rows827 : Fast.Chunk cfg 827 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
