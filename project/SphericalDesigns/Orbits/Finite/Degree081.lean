import SphericalDesigns.Orbits.Finite.Degree081.Part000
import SphericalDesigns.Orbits.Finite.Degree081.Part001
import SphericalDesigns.Orbits.Finite.Degree081.Part002
import SphericalDesigns.Orbits.Finite.Degree081.Part003
import SphericalDesigns.Orbits.Finite.Degree081.Part004
import SphericalDesigns.Orbits.Finite.Degree081.Part005
import SphericalDesigns.Orbits.Finite.Degree081.Part006
import SphericalDesigns.Orbits.Finite.Degree081.Part007
import SphericalDesigns.Orbits.Finite.Degree081.Part008
import SphericalDesigns.Orbits.Finite.Degree081.Part009
import SphericalDesigns.Orbits.Finite.Degree081.Part010
import SphericalDesigns.Orbits.Finite.Degree081.Part011
import SphericalDesigns.Orbits.Finite.Degree081.Part012
import SphericalDesigns.Orbits.Finite.Degree081.Part013
import SphericalDesigns.Orbits.Finite.Degree081.Part014
import SphericalDesigns.Orbits.Finite.Degree081.Part015
import SphericalDesigns.Orbits.Finite.Degree081.Part016
import SphericalDesigns.Orbits.Finite.Degree081.Part017
import SphericalDesigns.Orbits.Finite.Degree081.Part018
import SphericalDesigns.Orbits.Finite.Degree081.Part019
import SphericalDesigns.Orbits.Finite.Degree081.Part020
import SphericalDesigns.Orbits.Finite.Degree081.Part021
import SphericalDesigns.Orbits.Finite.Degree081.Part022
import SphericalDesigns.Orbits.Finite.Degree081.Part023
import SphericalDesigns.Orbits.Finite.Degree081.Part024
import SphericalDesigns.Orbits.Finite.Degree081.Part025
import SphericalDesigns.Orbits.Finite.Degree081.Part026
import SphericalDesigns.Orbits.Finite.Degree081.Part027
import SphericalDesigns.Orbits.Finite.Degree081.Part028
import SphericalDesigns.Orbits.Finite.Degree081.Part029
import SphericalDesigns.Orbits.Finite.Degree081.Part030
import SphericalDesigns.Orbits.Finite.Degree081.Part031

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 81 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows5 rows10)) (Fast.combine rows15 (Fast.combine rows20 rows25))) (Fast.combine (Fast.combine rows30 (Fast.combine rows35 rows40)) (Fast.combine rows45 (Fast.combine rows50 rows55)))) (Fast.combine (Fast.combine (Fast.combine rows60 (Fast.combine rows65 rows70)) (Fast.combine rows75 (Fast.combine rows79 rows84))) (Fast.combine (Fast.combine rows89 (Fast.combine rows94 rows99)) (Fast.combine rows104 (Fast.combine rows109 rows114))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows116 (Fast.combine rows121 rows126)) (Fast.combine rows131 (Fast.combine rows136 rows141))) (Fast.combine (Fast.combine rows146 (Fast.combine rows151 rows156)) (Fast.combine rows161 (Fast.combine rows166 rows171)))) (Fast.combine (Fast.combine (Fast.combine rows176 (Fast.combine rows181 rows184)) (Fast.combine rows189 (Fast.combine rows194 rows199))) (Fast.combine (Fast.combine rows204 (Fast.combine rows209 rows214)) (Fast.combine rows215 (Fast.combine rows220 rows225)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows230 (Fast.combine rows235 rows240)) (Fast.combine rows244 (Fast.combine rows249 rows254))) (Fast.combine (Fast.combine rows259 (Fast.combine rows264 rows269)) (Fast.combine rows271 (Fast.combine rows276 rows281)))) (Fast.combine (Fast.combine (Fast.combine rows286 (Fast.combine rows291 rows296)) (Fast.combine rows301 (Fast.combine rows306 rows311))) (Fast.combine (Fast.combine rows316 (Fast.combine rows319 rows324)) (Fast.combine rows329 (Fast.combine rows334 rows339))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows340 (Fast.combine rows345 rows350)) (Fast.combine rows355 (Fast.combine rows359 rows364))) (Fast.combine (Fast.combine rows369 (Fast.combine rows374 rows376)) (Fast.combine rows381 (Fast.combine rows386 rows391)))) (Fast.combine (Fast.combine (Fast.combine rows396 (Fast.combine rows401 rows404)) (Fast.combine rows409 (Fast.combine rows414 rows415))) (Fast.combine (Fast.combine rows420 (Fast.combine rows424 rows429)) (Fast.combine rows431 (Fast.combine rows436 rows439)))))))

end SphericalDesigns.Orbits.Degree081
