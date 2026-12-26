import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows762 : Fast.Chunk cfg 762 1 :=
  Fast.Band.valid (r:=16) (k:=38) (s:=2) (by decide +kernel)
theorem rows763 : Fast.Chunk cfg 763 1 :=
  Fast.Band.valid (r:=16) (k:=40) (s:=2) (by decide +kernel)
theorem rows764 : Fast.Chunk cfg 764 1 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
