import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeepBool#flip62(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeepBool#flip63(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeepBool#lchain(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeepBool#sum300(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeepBool#flip62(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeepBool#flip63(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeepBool#lchain(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeepBool#sum300(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeepBool#flip62(Z)Z"

achates_tv_active_leaf "active:review.DeepBool#flip62(Z)Z:0" ["review.DeepBool#flip62(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0") "review.DeepBool#flip62(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeepBool#flip62(Z)Z") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.DeepBool#flip62(Z)Z" (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeepBool#flip62(Z)Z" (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_reads _root_.Ir.doc "review.DeepBool#flip62(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "review.DeepBool#flip62(Z)Z"

achates_tv_route_record _root_.Ir.doc "review.DeepBool#flip62(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0") "review.DeepBool#flip62(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip62(Z)Z:0") "review.DeepBool#flip62(Z)Z"

achates_tv_words _root_.Ir.doc "review.DeepBool#flip62(Z)Z"

achates_tv_activation_root _root_.Ir.doc "review.DeepBool#flip63(Z)Z"

achates_tv_active_leaf "active:review.DeepBool#flip63(Z)Z:0" ["review.DeepBool#flip63(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0") "review.DeepBool#flip63(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeepBool#flip63(Z)Z") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.DeepBool#flip63(Z)Z" (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeepBool#flip63(Z)Z" (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_reads _root_.Ir.doc "review.DeepBool#flip63(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "review.DeepBool#flip63(Z)Z"

achates_tv_route_record _root_.Ir.doc "review.DeepBool#flip63(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0") "review.DeepBool#flip63(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#flip63(Z)Z:0") "review.DeepBool#flip63(Z)Z"

achates_tv_words _root_.Ir.doc "review.DeepBool#flip63(Z)Z"

achates_tv_activation_root _root_.Ir.doc "review.DeepBool#lchain(J)J"

achates_tv_active_leaf "active:review.DeepBool#lchain(J)J:0" ["review.DeepBool#lchain(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.DeepBool#lchain(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeepBool#lchain(J)J:0") "review.DeepBool#lchain(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeepBool#lchain(J)J") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.DeepBool#lchain(J)J" (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeepBool#lchain(J)J" (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_reads _root_.Ir.doc "review.DeepBool#lchain(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.DeepBool#lchain(J)J"

achates_tv_route_record _root_.Ir.doc "review.DeepBool#lchain(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0") "review.DeepBool#lchain(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#lchain(J)J:0") "review.DeepBool#lchain(J)J"

achates_tv_words _root_.Ir.doc "review.DeepBool#lchain(J)J"

achates_tv_activation_root _root_.Ir.doc "review.DeepBool#sum300(I)I"

achates_tv_active_leaf "active:review.DeepBool#sum300(I)I:0" ["review.DeepBool#sum300(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeepBool#sum300(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeepBool#sum300(I)I:0") "review.DeepBool#sum300(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeepBool#sum300(I)I") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeepBool#sum300(I)I" (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeepBool#sum300(I)I" (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeepBool#sum300(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeepBool#sum300(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeepBool#sum300(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0") "review.DeepBool#sum300(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeepBool#sum300(I)I:0") "review.DeepBool#sum300(I)I"

achates_tv_words _root_.Ir.doc "review.DeepBool#sum300(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.DeepBool#flip62(Z)Z" _root_.review.DeepBool.flip62

achates_tv_scalar_entry _root_.Ir.doc "review.DeepBool#flip63(Z)Z" _root_.review.DeepBool.flip63

achates_tv_scalar_entry _root_.Ir.doc "review.DeepBool#lchain(J)J" _root_.review.DeepBool.lchain

achates_tv_scalar_entry _root_.Ir.doc "review.DeepBool#sum300(I)I" _root_.review.DeepBool.sum300

-- tv-method: "review.DeepBool#flip62(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.DeepBool.flip62.tv : _root_.Sem.tv _root_.Ir.doc "review.DeepBool#flip62(Z)Z" _root_.review.DeepBool.flip62 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DeepBool#flip63(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.DeepBool.flip63.tv : _root_.Sem.tv _root_.Ir.doc "review.DeepBool#flip63(Z)Z" _root_.review.DeepBool.flip63 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DeepBool#lchain(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem review.DeepBool.lchain.tv : _root_.Sem.tv _root_.Ir.doc "review.DeepBool#lchain(J)J" _root_.review.DeepBool.lchain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DeepBool#sum300(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.DeepBool.sum300.tv : _root_.Sem.tv _root_.Ir.doc "review.DeepBool#sum300(I)I" _root_.review.DeepBool.sum300 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
