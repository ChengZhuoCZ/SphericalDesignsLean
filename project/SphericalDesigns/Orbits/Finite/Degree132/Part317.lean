import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows951 : Fast.Chunk cfg 951 1 :=
  Fast.Band.valid (r:=9) (k:=43) (s:=1) (by decide +kernel)
theorem rows952 : Fast.Chunk cfg 952 1 :=
  Fast.Band.valid (r:=9) (k:=44) (s:=1) (by decide +kernel)
theorem rows953 : Fast.Chunk cfg 953 1 :=
  Fast.Band.valid (r:=9) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
