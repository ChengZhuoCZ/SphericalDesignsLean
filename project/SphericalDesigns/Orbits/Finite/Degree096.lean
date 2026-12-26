import SphericalDesigns.Orbits.Finite.Degree096.Part000
import SphericalDesigns.Orbits.Finite.Degree096.Part001
import SphericalDesigns.Orbits.Finite.Degree096.Part002
import SphericalDesigns.Orbits.Finite.Degree096.Part003
import SphericalDesigns.Orbits.Finite.Degree096.Part004
import SphericalDesigns.Orbits.Finite.Degree096.Part005
import SphericalDesigns.Orbits.Finite.Degree096.Part006
import SphericalDesigns.Orbits.Finite.Degree096.Part007
import SphericalDesigns.Orbits.Finite.Degree096.Part008
import SphericalDesigns.Orbits.Finite.Degree096.Part009
import SphericalDesigns.Orbits.Finite.Degree096.Part010
import SphericalDesigns.Orbits.Finite.Degree096.Part011
import SphericalDesigns.Orbits.Finite.Degree096.Part012
import SphericalDesigns.Orbits.Finite.Degree096.Part013
import SphericalDesigns.Orbits.Finite.Degree096.Part014
import SphericalDesigns.Orbits.Finite.Degree096.Part015
import SphericalDesigns.Orbits.Finite.Degree096.Part016
import SphericalDesigns.Orbits.Finite.Degree096.Part017
import SphericalDesigns.Orbits.Finite.Degree096.Part018
import SphericalDesigns.Orbits.Finite.Degree096.Part019
import SphericalDesigns.Orbits.Finite.Degree096.Part020
import SphericalDesigns.Orbits.Finite.Degree096.Part021
import SphericalDesigns.Orbits.Finite.Degree096.Part022
import SphericalDesigns.Orbits.Finite.Degree096.Part023
import SphericalDesigns.Orbits.Finite.Degree096.Part024
import SphericalDesigns.Orbits.Finite.Degree096.Part025
import SphericalDesigns.Orbits.Finite.Degree096.Part026
import SphericalDesigns.Orbits.Finite.Degree096.Part027
import SphericalDesigns.Orbits.Finite.Degree096.Part028
import SphericalDesigns.Orbits.Finite.Degree096.Part029
import SphericalDesigns.Orbits.Finite.Degree096.Part030
import SphericalDesigns.Orbits.Finite.Degree096.Part031
import SphericalDesigns.Orbits.Finite.Degree096.Part032
import SphericalDesigns.Orbits.Finite.Degree096.Part033
import SphericalDesigns.Orbits.Finite.Degree096.Part034
import SphericalDesigns.Orbits.Finite.Degree096.Part035
import SphericalDesigns.Orbits.Finite.Degree096.Part036
import SphericalDesigns.Orbits.Finite.Degree096.Part037
import SphericalDesigns.Orbits.Finite.Degree096.Part038
import SphericalDesigns.Orbits.Finite.Degree096.Part039
import SphericalDesigns.Orbits.Finite.Degree096.Part040
import SphericalDesigns.Orbits.Finite.Degree096.Part041
import SphericalDesigns.Orbits.Finite.Degree096.Part042
import SphericalDesigns.Orbits.Finite.Degree096.Part043
import SphericalDesigns.Orbits.Finite.Degree096.Part044
import SphericalDesigns.Orbits.Finite.Degree096.Part045
import SphericalDesigns.Orbits.Finite.Degree096.Part046
import SphericalDesigns.Orbits.Finite.Degree096.Part047
import SphericalDesigns.Orbits.Finite.Degree096.Part048
import SphericalDesigns.Orbits.Finite.Degree096.Part049
import SphericalDesigns.Orbits.Finite.Degree096.Part050
import SphericalDesigns.Orbits.Finite.Degree096.Part051
import SphericalDesigns.Orbits.Finite.Degree096.Part052
import SphericalDesigns.Orbits.Finite.Degree096.Part053
import SphericalDesigns.Orbits.Finite.Degree096.Part054
import SphericalDesigns.Orbits.Finite.Degree096.Part055
import SphericalDesigns.Orbits.Finite.Degree096.Part056
import SphericalDesigns.Orbits.Finite.Degree096.Part057
import SphericalDesigns.Orbits.Finite.Degree096.Part058
import SphericalDesigns.Orbits.Finite.Degree096.Part059
import SphericalDesigns.Orbits.Finite.Degree096.Part060
import SphericalDesigns.Orbits.Finite.Degree096.Part061
import SphericalDesigns.Orbits.Finite.Degree096.Part062
import SphericalDesigns.Orbits.Finite.Degree096.Part063
import SphericalDesigns.Orbits.Finite.Degree096.Part064
import SphericalDesigns.Orbits.Finite.Degree096.Part065
import SphericalDesigns.Orbits.Finite.Degree096.Part066
import SphericalDesigns.Orbits.Finite.Degree096.Part067
import SphericalDesigns.Orbits.Finite.Degree096.Part068
import SphericalDesigns.Orbits.Finite.Degree096.Part069
import SphericalDesigns.Orbits.Finite.Degree096.Part070
import SphericalDesigns.Orbits.Finite.Degree096.Part071

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 96 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows3 rows6)) (Fast.combine rows9 (Fast.combine rows12 rows15))) (Fast.combine (Fast.combine rows18 (Fast.combine rows21 rows24)) (Fast.combine (Fast.combine rows27 rows30) (Fast.combine rows33 rows36)))) (Fast.combine (Fast.combine (Fast.combine rows39 (Fast.combine rows42 rows45)) (Fast.combine (Fast.combine rows48 rows51) (Fast.combine rows54 rows57))) (Fast.combine (Fast.combine rows60 (Fast.combine rows63 rows66)) (Fast.combine (Fast.combine rows69 rows72) (Fast.combine rows75 rows78))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows81 (Fast.combine rows84 rows87)) (Fast.combine rows90 (Fast.combine rows93 rows96))) (Fast.combine (Fast.combine rows99 (Fast.combine rows102 rows105)) (Fast.combine (Fast.combine rows108 rows111) (Fast.combine rows114 rows117)))) (Fast.combine (Fast.combine (Fast.combine rows120 (Fast.combine rows123 rows126)) (Fast.combine (Fast.combine rows129 rows132) (Fast.combine rows135 rows138))) (Fast.combine (Fast.combine rows141 (Fast.combine rows144 rows147)) (Fast.combine (Fast.combine rows150 rows153) (Fast.combine rows156 rows159)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows162 (Fast.combine rows165 rows168)) (Fast.combine rows171 (Fast.combine rows174 rows177))) (Fast.combine (Fast.combine rows180 (Fast.combine rows183 rows185)) (Fast.combine (Fast.combine rows188 rows191) (Fast.combine rows194 rows197)))) (Fast.combine (Fast.combine (Fast.combine rows200 (Fast.combine rows203 rows206)) (Fast.combine (Fast.combine rows209 rows212) (Fast.combine rows215 rows218))) (Fast.combine (Fast.combine rows221 (Fast.combine rows224 rows227)) (Fast.combine (Fast.combine rows230 rows233) (Fast.combine rows236 rows239))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows242 (Fast.combine rows245 rows248)) (Fast.combine rows251 (Fast.combine rows254 rows257))) (Fast.combine (Fast.combine rows260 (Fast.combine rows263 rows266)) (Fast.combine (Fast.combine rows269 rows272) (Fast.combine rows275 rows278)))) (Fast.combine (Fast.combine (Fast.combine rows281 (Fast.combine rows284 rows287)) (Fast.combine (Fast.combine rows290 rows293) (Fast.combine rows296 rows299))) (Fast.combine (Fast.combine rows302 (Fast.combine rows305 rows308)) (Fast.combine (Fast.combine rows311 rows314) (Fast.combine rows317 rows320))))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows323 (Fast.combine rows326 rows329)) (Fast.combine rows332 (Fast.combine rows335 rows338))) (Fast.combine (Fast.combine rows339 (Fast.combine rows342 rows345)) (Fast.combine (Fast.combine rows348 rows351) (Fast.combine rows354 rows357)))) (Fast.combine (Fast.combine (Fast.combine rows360 (Fast.combine rows363 rows366)) (Fast.combine (Fast.combine rows369 rows372) (Fast.combine rows375 rows378))) (Fast.combine (Fast.combine rows381 (Fast.combine rows384 rows387)) (Fast.combine (Fast.combine rows390 rows393) (Fast.combine rows396 rows399))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows402 (Fast.combine rows404 rows407)) (Fast.combine rows410 (Fast.combine rows413 rows416))) (Fast.combine (Fast.combine rows419 (Fast.combine rows422 rows425)) (Fast.combine (Fast.combine rows428 rows431) (Fast.combine rows434 rows437)))) (Fast.combine (Fast.combine (Fast.combine rows440 (Fast.combine rows443 rows446)) (Fast.combine (Fast.combine rows449 rows452) (Fast.combine rows455 rows458))) (Fast.combine (Fast.combine rows461 (Fast.combine rows464 rows467)) (Fast.combine (Fast.combine rows470 rows473) (Fast.combine rows476 rows479)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows482 (Fast.combine rows485 rows488)) (Fast.combine rows491 (Fast.combine rows494 rows497))) (Fast.combine (Fast.combine rows500 (Fast.combine rows503 rows506)) (Fast.combine (Fast.combine rows509 rows510) (Fast.combine rows513 rows516)))) (Fast.combine (Fast.combine (Fast.combine rows519 (Fast.combine rows522 rows525)) (Fast.combine (Fast.combine rows528 rows531) (Fast.combine rows534 rows537))) (Fast.combine (Fast.combine rows540 (Fast.combine rows543 rows546)) (Fast.combine (Fast.combine rows549 rows551) (Fast.combine rows554 rows557))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows560 (Fast.combine rows563 rows566)) (Fast.combine rows569 (Fast.combine rows572 rows575))) (Fast.combine (Fast.combine rows578 (Fast.combine rows581 rows584)) (Fast.combine (Fast.combine rows587 rows590) (Fast.combine rows593 rows596)))) (Fast.combine (Fast.combine (Fast.combine rows599 (Fast.combine rows602 rows605)) (Fast.combine (Fast.combine rows608 rows609) (Fast.combine rows612 rows615))) (Fast.combine (Fast.combine rows618 (Fast.combine rows621 rows624)) (Fast.combine (Fast.combine rows626 rows629) (Fast.combine rows632 rows635))))))))

end SphericalDesigns.Orbits.Degree096
