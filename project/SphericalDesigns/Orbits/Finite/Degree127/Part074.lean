import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows443 : Fast.Chunk cfg 443 2 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 2 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=2) (by decide +kernel)
theorem rows447 : Fast.Chunk cfg 447 2 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127
