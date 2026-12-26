import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 9 2) 0 16=16071458996:=by decide +kernel
private theorem chunk1 : slice (capTerm 9 2) 16 16=119355459400:=by decide +kernel
private theorem chunk2 : slice (capTerm 9 2) 32 16=1717547535744:=by decide +kernel
private theorem chunk3 : slice (capTerm 9 2) 48 16=25384049558374:=by decide +kernel
private theorem chunk4 : slice (capTerm 9 2) 64 16=2527273000057132:=by decide +kernel
private theorem chunk5 : slice (capTerm 9 2) 80 16=709839276024274566:=by decide +kernel
private theorem chunk6 : slice (capTerm 9 2) 96 16=2943275794248604792:=by decide +kernel
private theorem chunk7 : slice (capTerm 9 2) 112 16=1953374386183191403:=by decide +kernel
private theorem chunk8 : slice (capTerm 9 2) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 9 2) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 9 2) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 9 2) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 9 2) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 9 2) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 9 2) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 9 2) 240 10=0:=by decide +kernel
theorem P09C02:Stripe (ineqCap 9) 2 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
