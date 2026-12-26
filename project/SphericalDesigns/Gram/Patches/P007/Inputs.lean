import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P007
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨93,wideNat% "AQAA",#[
  Patch.decode (wideNat% "f////////////3GgaLKKkAFV2IHlA8eZf////////////38M53llGwSabOKWAAAAgAAAAAAAAAAAAAAAAAAAAAfqZ+zaafaogAAAAAAAAAAAAAAAAAAAAVl2BSDqA4emgAAAAAAAAAAAAAAAAAAAEduOWm+l57oVgAAAAAAAAAAAAAAAAAACo3PHRX4CI39OgAAAAAAAAAAAAAAAAAAccGytccg9wys1gAAAAAAAAAAAAAAAAAOGE6bGXC3gsBjjgAAAAAAAAAAAAAAAAB2vsT2GvXJCxk7vgAAAAAAAAAAAAAAAAu9WKl6CXgBgc7kcgAAAAAAAAAAAAAAAEhyvocKb+HvAnxn8gAAAAAAAAAAAAAABUG7bsR+WeYxqRbKTgAAAAAAAAAAAAAAFR+mQarJmesxCtV6ggAAAAAAAAAAAAAA8v0xqTqKG4NbSSHwcgAAAAAAAAAAAAAB3lZP9iqc5MhPizLEfgAAAAAAAAAAAAAHqnVL9AtZZ1JO11KgzgAAAAAAAAAAAAAAa9/iTsBde88aEFcUof////////////3GmUiOOaAidTmeqMjRHf////////////37Nm1dfw/+g6zRWAAAAgAAAAAAAAAAAAAAAAAAAAAgB/oDAjPrJgAAAAAAAAAAAAAAAAAAAAVrOPNx2AVgWgAAAAAAAAAAAAAAAAAAAEg7oTBLxofRBgAAAAAAAAAAAAAAAAAACpa8rER9DoRjsgAAAAAAAAAAAAAAAAAAcvSqG3FJMaH8MgAAAAAAAAAAAAAAAAAOIVEI2PIEFovFDgAAAAAAAAAAAAAAAAB32sMq8BkVULSwxgAAAAAAAAAAAAAAAAvBM8RhkfwGTCXYzgAAAAAAAAAAAAAAAEj21AaoB78j+xYRjgAAAAAAAAAAAAAABUCh9Pd7DACB1mfmRgAAAAAAAAAAAAAAFSxaH4MeHdIma9rSOgAAAAAAAAAAAAAA8aV9TRRkj8If+/jhPgAAAAAAAAAAAAAB2GMPbWdizXdAPp7rRgAAAAAAAAAAAAAHdR7MYT6J6aDFHfeYTgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_2 : List Patch.Pair := [
  (-2887207277589116831086585886657465,entryNat% (Set00.value 2 false 16)),
  (-2620423399353984000000000000000000,entryNat% (Set00.value 2 false 15)),
  (577022056219867849,entryNat% (Set00.value 2 false 14)),
  (24989978299895732246,entryNat% (Set00.value 2 false 13)),
  (333115585482146837569,entryNat% (Set00.value 2 false 12)),
  (12501067939107978680556,entryNat% (Set00.value 2 false 11)),
  (135715760529123670785804,entryNat% (Set00.value 2 false 10)),
  (4270573598083730964148547,entryNat% (Set00.value 2 false 9)),
  (36223812159125337787935793,entryNat% (Set00.value 2 false 8)),
  (909475563625890395737126451,entryNat% (Set00.value 2 false 7)),
  (5645329430811183204167681123,entryNat% (Set00.value 2 false 6)),
  (104035911769869949096739600785,entryNat% (Set00.value 2 false 5)),
  (419379426341877538346728076430,entryNat% (Set00.value 2 false 4)),
  (4786300918071019852808870312015,entryNat% (Set00.value 2 false 3)),
  (9356587593309363868870321355473,entryNat% (Set00.value 2 false 2)),
  (37814023467528911706058901022227,entryNat% (Set00.value 2 false 1)),
  (0,entryNat% (Set00.value 2 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_2]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_2 : List Patch.Pair := [
  (-2887675665035746263314704749049959,entryNat% (Set00.value 2 true 16)),
  (-2615408463126144000000000000000000,entryNat% (Set00.value 2 true 15)),
  (570382569790109352,entryNat% (Set00.value 2 true 14)),
  (24893089629260187558,entryNat% (Set00.value 2 true 13)),
  (329415331229632805397,entryNat% (Set00.value 2 true 12)),
  (12459894962996178550606,entryNat% (Set00.value 2 true 11)),
  (134300127897037446523701,entryNat% (Set00.value 2 true 10)),
  (4259937073079828261902563,entryNat% (Set00.value 2 true 9)),
  (35888532410466662206557935,entryNat% (Set00.value 2 true 8)),
  (908310195621473337742702876,entryNat% (Set00.value 2 true 7)),
  (5605409497816793984232528380,entryNat% (Set00.value 2 true 6)),
  (104120982605739142105304248979,entryNat% (Set00.value 2 true 5)),
  (418396609973590898691095748256,entryNat% (Set00.value 2 true 4)),
  (4812893768115432392582364691484,entryNat% (Set00.value 2 true 3)),
  (9474443515072740504891558768927,entryNat% (Set00.value 2 true 2)),
  (38870489105259744260514230085683,entryNat% (Set00.value 2 true 1)),
  (2136675533836193427597846496552,entryNat% (Set00.value 2 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_2]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P007
