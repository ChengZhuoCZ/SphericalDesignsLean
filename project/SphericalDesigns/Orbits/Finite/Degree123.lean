import SphericalDesigns.Orbits.Finite.Degree123.Part000
import SphericalDesigns.Orbits.Finite.Degree123.Part001
import SphericalDesigns.Orbits.Finite.Degree123.Part002
import SphericalDesigns.Orbits.Finite.Degree123.Part003
import SphericalDesigns.Orbits.Finite.Degree123.Part004
import SphericalDesigns.Orbits.Finite.Degree123.Part005
import SphericalDesigns.Orbits.Finite.Degree123.Part006
import SphericalDesigns.Orbits.Finite.Degree123.Part007
import SphericalDesigns.Orbits.Finite.Degree123.Part008
import SphericalDesigns.Orbits.Finite.Degree123.Part009
import SphericalDesigns.Orbits.Finite.Degree123.Part010
import SphericalDesigns.Orbits.Finite.Degree123.Part011
import SphericalDesigns.Orbits.Finite.Degree123.Part012
import SphericalDesigns.Orbits.Finite.Degree123.Part013
import SphericalDesigns.Orbits.Finite.Degree123.Part014
import SphericalDesigns.Orbits.Finite.Degree123.Part015
import SphericalDesigns.Orbits.Finite.Degree123.Part016
import SphericalDesigns.Orbits.Finite.Degree123.Part017
import SphericalDesigns.Orbits.Finite.Degree123.Part018
import SphericalDesigns.Orbits.Finite.Degree123.Part019
import SphericalDesigns.Orbits.Finite.Degree123.Part020
import SphericalDesigns.Orbits.Finite.Degree123.Part021
import SphericalDesigns.Orbits.Finite.Degree123.Part022
import SphericalDesigns.Orbits.Finite.Degree123.Part023
import SphericalDesigns.Orbits.Finite.Degree123.Part024
import SphericalDesigns.Orbits.Finite.Degree123.Part025
import SphericalDesigns.Orbits.Finite.Degree123.Part026
import SphericalDesigns.Orbits.Finite.Degree123.Part027
import SphericalDesigns.Orbits.Finite.Degree123.Part028
import SphericalDesigns.Orbits.Finite.Degree123.Part029
import SphericalDesigns.Orbits.Finite.Degree123.Part030
import SphericalDesigns.Orbits.Finite.Degree123.Part031
import SphericalDesigns.Orbits.Finite.Degree123.Part032
import SphericalDesigns.Orbits.Finite.Degree123.Part033
import SphericalDesigns.Orbits.Finite.Degree123.Part034
import SphericalDesigns.Orbits.Finite.Degree123.Part035
import SphericalDesigns.Orbits.Finite.Degree123.Part036
import SphericalDesigns.Orbits.Finite.Degree123.Part037
import SphericalDesigns.Orbits.Finite.Degree123.Part038
import SphericalDesigns.Orbits.Finite.Degree123.Part039
import SphericalDesigns.Orbits.Finite.Degree123.Part040
import SphericalDesigns.Orbits.Finite.Degree123.Part041
import SphericalDesigns.Orbits.Finite.Degree123.Part042
import SphericalDesigns.Orbits.Finite.Degree123.Part043
import SphericalDesigns.Orbits.Finite.Degree123.Part044
import SphericalDesigns.Orbits.Finite.Degree123.Part045
import SphericalDesigns.Orbits.Finite.Degree123.Part046
import SphericalDesigns.Orbits.Finite.Degree123.Part047
import SphericalDesigns.Orbits.Finite.Degree123.Part048
import SphericalDesigns.Orbits.Finite.Degree123.Part049
import SphericalDesigns.Orbits.Finite.Degree123.Part050
import SphericalDesigns.Orbits.Finite.Degree123.Part051
import SphericalDesigns.Orbits.Finite.Degree123.Part052
import SphericalDesigns.Orbits.Finite.Degree123.Part053
import SphericalDesigns.Orbits.Finite.Degree123.Part054
import SphericalDesigns.Orbits.Finite.Degree123.Part055
import SphericalDesigns.Orbits.Finite.Degree123.Part056
import SphericalDesigns.Orbits.Finite.Degree123.Part057
import SphericalDesigns.Orbits.Finite.Degree123.Part058

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 123 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows3) (Fast.combine rows6 (Fast.combine rows9 rows12))) (Fast.combine (Fast.combine rows15 (Fast.combine rows18 rows21)) (Fast.combine rows24 (Fast.combine rows27 rows30)))) (Fast.combine (Fast.combine (Fast.combine rows33 rows36) (Fast.combine rows39 (Fast.combine rows42 rows45))) (Fast.combine (Fast.combine rows48 (Fast.combine rows51 rows54)) (Fast.combine rows57 (Fast.combine rows60 rows61))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows64 rows67) (Fast.combine rows70 (Fast.combine rows73 rows76))) (Fast.combine (Fast.combine rows79 (Fast.combine rows82 rows85)) (Fast.combine rows88 (Fast.combine rows91 rows94)))) (Fast.combine (Fast.combine (Fast.combine rows97 rows100) (Fast.combine rows103 (Fast.combine rows106 rows109))) (Fast.combine (Fast.combine rows112 (Fast.combine rows115 rows118)) (Fast.combine rows119 (Fast.combine rows122 rows125)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows128 rows131) (Fast.combine rows134 (Fast.combine rows137 rows140))) (Fast.combine (Fast.combine rows143 (Fast.combine rows146 rows149)) (Fast.combine rows152 (Fast.combine rows155 rows158)))) (Fast.combine (Fast.combine (Fast.combine rows161 rows164) (Fast.combine rows167 (Fast.combine rows170 rows173))) (Fast.combine (Fast.combine rows176 (Fast.combine rows179 rows182)) (Fast.combine rows185 (Fast.combine rows188 rows191))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows194 rows197) (Fast.combine rows200 (Fast.combine rows203 rows206))) (Fast.combine (Fast.combine rows209 (Fast.combine rows212 rows215)) (Fast.combine rows218 (Fast.combine rows221 rows223)))) (Fast.combine (Fast.combine (Fast.combine rows226 rows229) (Fast.combine rows232 (Fast.combine rows235 rows238))) (Fast.combine (Fast.combine rows241 (Fast.combine rows244 rows247)) (Fast.combine rows250 (Fast.combine rows253 rows256))))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows259 rows262) (Fast.combine rows265 (Fast.combine rows268 rows269))) (Fast.combine (Fast.combine rows272 (Fast.combine rows275 rows278)) (Fast.combine rows281 (Fast.combine rows284 rows287)))) (Fast.combine (Fast.combine (Fast.combine rows290 rows293) (Fast.combine rows296 (Fast.combine rows299 rows302))) (Fast.combine (Fast.combine rows305 (Fast.combine rows308 rows311)) (Fast.combine rows314 (Fast.combine rows317 rows320))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows323 rows326) (Fast.combine rows329 (Fast.combine rows332 rows335))) (Fast.combine (Fast.combine rows338 (Fast.combine rows341 rows344)) (Fast.combine rows347 (Fast.combine rows349 rows352)))) (Fast.combine (Fast.combine (Fast.combine rows355 rows358) (Fast.combine rows361 (Fast.combine rows364 rows367))) (Fast.combine (Fast.combine rows370 (Fast.combine rows373 rows376)) (Fast.combine rows379 (Fast.combine rows382 rows383)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows386 rows389) (Fast.combine rows392 (Fast.combine rows395 rows398))) (Fast.combine (Fast.combine rows401 (Fast.combine rows404 rows407)) (Fast.combine rows410 (Fast.combine rows413 rows416)))) (Fast.combine (Fast.combine (Fast.combine rows419 rows422) (Fast.combine rows425 (Fast.combine rows428 rows431))) (Fast.combine (Fast.combine rows434 (Fast.combine rows437 rows439)) (Fast.combine rows442 (Fast.combine rows445 rows448))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows451 rows454) (Fast.combine rows457 (Fast.combine rows460 rows461))) (Fast.combine (Fast.combine rows464 (Fast.combine rows467 rows470)) (Fast.combine rows473 (Fast.combine rows476 rows479)))) (Fast.combine (Fast.combine (Fast.combine rows482 rows485) (Fast.combine rows488 (Fast.combine rows491 rows493))) (Fast.combine (Fast.combine rows496 (Fast.combine rows499 rows502)) (Fast.combine rows503 (Fast.combine rows506 rows509))))))))

end SphericalDesigns.Orbits.Degree123
