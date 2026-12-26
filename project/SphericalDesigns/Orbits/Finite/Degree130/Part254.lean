import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows762 : Fast.Chunk cfg 762 1 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=1) (by decide +kernel)
theorem rows763 : Fast.Chunk cfg 763 1 :=
  Fast.Band.valid (r:=7) (k:=57) (s:=1) (by decide +kernel)
theorem rows764 : Fast.Chunk cfg 764 1 :=
  Fast.Band.valid (r:=7) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
