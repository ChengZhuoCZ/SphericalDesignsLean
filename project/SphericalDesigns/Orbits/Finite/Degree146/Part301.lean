import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows903 : Fast.Chunk cfg 903 1 :=
  Fast.Band.valid (r:=7) (k:=43) (s:=1) (by decide +kernel)
theorem rows904 : Fast.Chunk cfg 904 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)
theorem rows905 : Fast.Chunk cfg 905 1 :=
  Fast.Band.valid (r:=7) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
