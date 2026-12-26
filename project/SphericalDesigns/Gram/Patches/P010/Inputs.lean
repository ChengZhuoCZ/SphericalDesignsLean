import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P010
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨115,wideNat% "AAEAAAAA",#[
  Patch.decode (wideNat% "f////////////qPAyMfNz3iqc5EV4nKkf////////////2RpjOi/e3lZDiH4AAAAf////////////////////uw9bl4ZE7B6f///////////////////5MgpFj75pYw2f//////////////////+SqqnL7VTVT8Qf//////////////////bIKd4/bL5Nb/uf/////////////////4VqKSYdWkxob97f////////////////93i5p+NZCLT8bs/f////////////////pcbumiks8fDw9Kyf///////////////7FgD+YcDnvvPkgvnf///////////////ZIsF3bAJZMCd32zJf//////////////58HO7Wl9BfqZx3rbNf//////////////f+bu/BbeP8iCWyJsUf/////////////9CUdy8cvsIPl5Q1//Zf/////////////4BCfY3iopmzRVzvHPNf/////////////xyHgZ77dpOLsE3c/wcf//////////////Uet1k7IQPmE4Wf3uFf////////////qPe7Pj5iAwODlOUOYwsf////////////2T22l7+vJAoAFDUAAAAf////////////////////upJwFpnXU/Ff///////////////////5EBAn/zSsGA9f//////////////////+R+aEsjUqPaQpf//////////////////aZ/bzyVqH+nRPf/////////////////4TAVyqErfP0dKgf////////////////904TK2kSiE1tehEf////////////////pWVd0tVgqft/lwUf///////////////6/a8LY5Ia0lGqi6jf///////////////ZCerd6XW97sLeouRf//////////////501xhmjQ9rQT7s8SGf//////////////f/nBVup4lc8qnMV89f/////////////8/GE5vE72AtWoWFqG7f/////////////4FnlhDPRI34h8zmHttf/////////////xsrfo/+WtQh8ZAe4vZgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_4 : List Patch.Pair := [
  (-7060898960141966313071473148195796,entryNat% (Set01.value 0 false 16)),
  (-3144498187617024000000000000000000,entryNat% (Set01.value 0 false 15)),
  (-20011251974730330171,entryNat% (Set01.value 0 false 14)),
  (-511878957738715226051,entryNat% (Set01.value 0 false 13)),
  (-8118403539238851337175,entryNat% (Set01.value 0 false 12)),
  (-177532116921511097764785,entryNat% (Set01.value 0 false 11)),
  (-2328101552140683175669088,entryNat% (Set01.value 0 false 10)),
  (-42046536698714547819255740,entryNat% (Set01.value 0 false 9)),
  (-438134239323229458215838700,entryNat% (Set01.value 0 false 8)),
  (-6200900809368222341841408349,entryNat% (Set01.value 0 false 7)),
  (-48231703693383733658486404207,entryNat% (Set01.value 0 false 6)),
  (-489184118438030226962483264378,entryNat% (Set01.value 0 false 5)),
  (-2535784365940663571287112589507,entryNat% (Set01.value 0 false 4)),
  (-15283512904256552083360431300165,entryNat% (Set01.value 0 false 3)),
  (-40119673060183002044498342020243,entryNat% (Set01.value 0 false 2)),
  (-72519153422802076356516117771303,entryNat% (Set01.value 0 false 1)),
  (0,entryNat% (Set01.value 0 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_4]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_4 : List Patch.Pair := [
  (-7063287005921579552914046824844636,entryNat% (Set01.value 0 true 16)),
  (-3155693331829248000000000000000000,entryNat% (Set01.value 0 true 15)),
  (-19870604630462058374,entryNat% (Set01.value 0 true 14)),
  (-502085750322504561610,entryNat% (Set01.value 0 true 13)),
  (-8067377054521391497456,entryNat% (Set01.value 0 true 12)),
  (-174125196381671500955666,entryNat% (Set01.value 0 true 11)),
  (-2315571029725899250352261,entryNat% (Set01.value 0 true 10)),
  (-41240894613291003605304513,entryNat% (Set01.value 0 true 9)),
  (-436291278351096594982251854,entryNat% (Set01.value 0 true 8)),
  (-6083295954233296620100645913,entryNat% (Set01.value 0 true 7)),
  (-48111593141955762023833834295,entryNat% (Set01.value 0 true 6)),
  (-480180824023868694487824943411,entryNat% (Set01.value 0 true 5)),
  (-2537240624319481277495633208556,entryNat% (Set01.value 0 true 4)),
  (-15028015738308463593413881102375,entryNat% (Set01.value 0 true 3)),
  (-40482508021663279081986174716979,entryNat% (Set01.value 0 true 2)),
  (-72088335498892302869896832484324,entryNat% (Set01.value 0 true 1)),
  (-3448014330223696042325115438203,entryNat% (Set01.value 0 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_4]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P010
