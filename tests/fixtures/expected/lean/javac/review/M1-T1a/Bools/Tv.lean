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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Bools#constTrue()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Bools#flip(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Bools#mix(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Bools#unused(ZI)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Bools#constTrue()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Bools#flip(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Bools#mix(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Bools#unused(ZI)I"

achates_tv_activation_root _root_.Ir.doc "review.Bools#constTrue()Z"

achates_tv_active_leaf "active:review.Bools#constTrue()Z:0" ["review.Bools#constTrue()Z"]

achates_tv_order_key (achates_tv_active% "active:review.Bools#constTrue()Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Bools#constTrue()Z:0") "review.Bools#constTrue()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Bools#constTrue()Z") (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#constTrue()Z:0") (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Bools#constTrue()Z" (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Bools#constTrue()Z" (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_reads _root_.Ir.doc "review.Bools#constTrue()Z"

achates_tv_empty_reads _root_.Ir.doc "review.Bools#constTrue()Z"

achates_tv_route_record _root_.Ir.doc "review.Bools#constTrue()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#constTrue()Z:0") "review.Bools#constTrue()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#constTrue()Z:0") (achates_tv_active% "active:review.Bools#constTrue()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#constTrue()Z:0") "review.Bools#constTrue()Z"

achates_tv_words _root_.Ir.doc "review.Bools#constTrue()Z"

achates_tv_activation_root _root_.Ir.doc "review.Bools#flip(Z)Z"

achates_tv_active_leaf "active:review.Bools#flip(Z)Z:0" ["review.Bools#flip(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Bools#flip(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Bools#flip(Z)Z:0") "review.Bools#flip(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Bools#flip(Z)Z") (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#flip(Z)Z:0") (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Bools#flip(Z)Z" (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Bools#flip(Z)Z" (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_reads _root_.Ir.doc "review.Bools#flip(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Bools#flip(Z)Z"

achates_tv_route_record _root_.Ir.doc "review.Bools#flip(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#flip(Z)Z:0") "review.Bools#flip(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#flip(Z)Z:0") (achates_tv_active% "active:review.Bools#flip(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#flip(Z)Z:0") "review.Bools#flip(Z)Z"

achates_tv_words _root_.Ir.doc "review.Bools#flip(Z)Z"

achates_tv_activation_root _root_.Ir.doc "review.Bools#mix(ZZ)Z"

achates_tv_active_leaf "active:review.Bools#mix(ZZ)Z:0" ["review.Bools#mix(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0") "review.Bools#mix(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Bools#mix(ZZ)Z") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Bools#mix(ZZ)Z" (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Bools#mix(ZZ)Z" (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "review.Bools#mix(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Bools#mix(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "review.Bools#mix(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0") "review.Bools#mix(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#mix(ZZ)Z:0") "review.Bools#mix(ZZ)Z"

achates_tv_words _root_.Ir.doc "review.Bools#mix(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "review.Bools#unused(ZI)I"

achates_tv_active_leaf "active:review.Bools#unused(ZI)I:0" ["review.Bools#unused(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:review.Bools#unused(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Bools#unused(ZI)I:0") "review.Bools#unused(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Bools#unused(ZI)I") (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#unused(ZI)I:0") (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Bools#unused(ZI)I" (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Bools#unused(ZI)I" (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_reads _root_.Ir.doc "review.Bools#unused(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "review.Bools#unused(ZI)I"

achates_tv_route_record _root_.Ir.doc "review.Bools#unused(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#unused(ZI)I:0") "review.Bools#unused(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#unused(ZI)I:0") (achates_tv_active% "active:review.Bools#unused(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Bools#unused(ZI)I:0") "review.Bools#unused(ZI)I"

achates_tv_words _root_.Ir.doc "review.Bools#unused(ZI)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Bools#constTrue()Z" _root_.review.Bools.constTrue

achates_tv_scalar_entry _root_.Ir.doc "review.Bools#flip(Z)Z" _root_.review.Bools.flip

achates_tv_scalar_entry _root_.Ir.doc "review.Bools#mix(ZZ)Z" _root_.review.Bools.mix

achates_tv_scalar_entry _root_.Ir.doc "review.Bools#unused(ZI)I" _root_.review.Bools.unused

-- tv-method: "review.Bools#constTrue()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Bools.constTrue.tv : _root_.Sem.tv _root_.Ir.doc "review.Bools#constTrue()Z" _root_.review.Bools.constTrue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Bools#flip(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Bools.flip.tv : _root_.Sem.tv _root_.Ir.doc "review.Bools#flip(Z)Z" _root_.review.Bools.flip [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Bools#mix(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ior,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Bools.mix.tv : _root_.Sem.tv _root_.Ir.doc "review.Bools#mix(ZZ)Z" _root_.review.Bools.mix [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Bools#unused(ZI)I"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Bools.unused.tv : _root_.Sem.tv _root_.Ir.doc "review.Bools#unused(ZI)I" _root_.review.Bools.unused [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
