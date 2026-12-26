import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows936 : Fast.Chunk cfg 936 1 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=1) (by decide +kernel)
theorem rows937 : Fast.Chunk cfg 937 1 :=
  Fast.Band.valid (r:=7) (k:=77) (s:=1) (by decide +kernel)
theorem rows938 : Fast.Chunk cfg 938 1 :=
  Fast.Band.valid (r:=7) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
