import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows359 : Fast.Chunk cfg 359 2 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)
theorem rows361 : Fast.Chunk cfg 361 2 :=
  Fast.Band.valid (r:=6) (k:=76) (s:=2) (by decide +kernel)
theorem rows363 : Fast.Chunk cfg 363 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
