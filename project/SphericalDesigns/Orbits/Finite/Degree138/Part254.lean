import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows762 : Fast.Chunk cfg 762 1 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)
theorem rows763 : Fast.Chunk cfg 763 1 :=
  Fast.Band.valid (r:=7) (k:=1) (s:=1) (by decide +kernel)
theorem rows764 : Fast.Chunk cfg 764 1 :=
  Fast.Band.valid (r:=7) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
