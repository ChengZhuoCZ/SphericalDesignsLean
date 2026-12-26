import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows323 : Fast.Chunk cfg 323 3 :=
  Fast.Band.valid (r:=3) (k:=57) (s:=1) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 3 :=
  Fast.Band.valid (r:=3) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096
