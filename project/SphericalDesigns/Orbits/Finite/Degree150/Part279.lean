import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows837 : Fast.Chunk cfg 837 1 :=
  Fast.Band.valid (r:=6) (k:=82) (s:=1) (by decide +kernel)
theorem rows838 : Fast.Chunk cfg 838 1 :=
  Fast.Band.valid (r:=6) (k:=83) (s:=1) (by decide +kernel)
theorem rows839 : Fast.Chunk cfg 839 1 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
