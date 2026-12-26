import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows762 : Fast.Chunk cfg 762 1 :=
  Fast.Band.valid (r:=6) (k:=67) (s:=1) (by decide +kernel)
theorem rows763 : Fast.Chunk cfg 763 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=1) (by decide +kernel)
theorem rows764 : Fast.Chunk cfg 764 1 :=
  Fast.Band.valid (r:=6) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
