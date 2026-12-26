import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 9 5) 0 16=46753390:=by decide +kernel
private theorem chunk1 : slice (capTerm 9 5) 16 16=523338016:=by decide +kernel
private theorem chunk2 : slice (capTerm 9 5) 32 16=4151915949:=by decide +kernel
private theorem chunk3 : slice (capTerm 9 5) 48 16=141542300539:=by decide +kernel
private theorem chunk4 : slice (capTerm 9 5) 64 16=14983038085519:=by decide +kernel
private theorem chunk5 : slice (capTerm 9 5) 80 16=1816261070515337:=by decide +kernel
private theorem chunk6 : slice (capTerm 9 5) 96 16=4545203303723366:=by decide +kernel
private theorem chunk7 : slice (capTerm 9 5) 112 16=3920009958522909:=by decide +kernel
private theorem chunk8 : slice (capTerm 9 5) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 9 5) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 9 5) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 9 5) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 9 5) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 9 5) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 9 5) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 9 5) 240 10=0:=by decide +kernel
theorem P09C05:Stripe (ineqCap 9) 5 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
