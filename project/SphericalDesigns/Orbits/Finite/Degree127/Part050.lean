import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=2) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 2 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
