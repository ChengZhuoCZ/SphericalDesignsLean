import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 2 :=
  Fast.Band.valid (r:=0) (k:=122) (s:=2) (by decide +kernel)
theorem rows62 : Fast.Chunk cfg 62 1 :=
  Fast.Band.valid (r:=0) (k:=126) (s:=2) (by decide +kernel)
theorem rows63 : Fast.Chunk cfg 63 2 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
