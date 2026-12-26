import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows762 : Fast.Chunk cfg 762 1 :=
  Fast.Band.valid (r:=8) (k:=11) (s:=1) (by decide +kernel)
theorem rows763 : Fast.Chunk cfg 763 1 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=1) (by decide +kernel)
theorem rows764 : Fast.Chunk cfg 764 1 :=
  Fast.Band.valid (r:=8) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128
