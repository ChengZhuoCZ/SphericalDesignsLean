import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows255 : Fast.Chunk cfg 255 1 :=
  Fast.Band.valid (r:=1) (k:=107) (s:=1) (by decide +kernel)
theorem rows256 : Fast.Chunk cfg 256 1 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=1) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 1 :=
  Fast.Band.valid (r:=1) (k:=109) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
