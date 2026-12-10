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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 4

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordVars#camel(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordVars#upper(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordVars#camel(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordVars#upper(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I"

achates_tv_active_leaf "active:spec.NamesFourWordVars#camel(II)I:0" ["spec.NamesFourWordVars#camel(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0") "spec.NamesFourWordVars#camel(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0") "spec.NamesFourWordVars#camel(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#camel(II)I:0") "spec.NamesFourWordVars#camel(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_active_leaf "active:spec.NamesFourWordVars#div\x53orry(II)I:0" ["spec.NamesFourWordVars#div\x53orry(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0") "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0") "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#div\x53orry(II)I:0") "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_active_leaf "active:spec.NamesFourWordVars#fourParams(IIII)I:0" ["spec.NamesFourWordVars#fourParams(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0") "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I" (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I" (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0") "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#fourParams(IIII)I:0") "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_active_leaf "active:spec.NamesFourWordVars#locals(JJ)J:0" ["spec.NamesFourWordVars#locals(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0") "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J" (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J" (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0") "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#locals(JJ)J:0") "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_active_leaf "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0" ["spec.NamesFourWordVars#rem\x41xiom(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0") "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0") "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#rem\x41xiom(II)I:0") "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I"

achates_tv_active_leaf "active:spec.NamesFourWordVars#upper(II)I:0" ["spec.NamesFourWordVars#upper(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0") "spec.NamesFourWordVars#upper(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I" (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0") "spec.NamesFourWordVars#upper(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordVars#upper(II)I:0") "spec.NamesFourWordVars#upper(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I" _root_.spec.NamesFourWordVars.camel

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I" _root_.spec.NamesFourWordVars.divSo_rry

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I" _root_.spec.NamesFourWordVars.fourParams

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J" _root_.spec.NamesFourWordVars.locals

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I" _root_.spec.NamesFourWordVars.remAx_iom

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I" _root_.spec.NamesFourWordVars.upper

-- tv-method: "spec.NamesFourWordVars#camel(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordVars.camel.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordVars#camel(II)I" _root_.spec.NamesFourWordVars.camel [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordVars#div\x53orry(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordVars.divSo_rry.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordVars#div\x53orry(II)I" _root_.spec.NamesFourWordVars.divSo_rry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordVars#fourParams(IIII)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordVars.fourParams.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordVars#fourParams(IIII)I" _root_.spec.NamesFourWordVars.fourParams [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordVars#locals(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesFourWordVars.locals.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordVars#locals(JJ)J" _root_.spec.NamesFourWordVars.locals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordVars#rem\x41xiom(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordVars.remAx_iom.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordVars#rem\x41xiom(II)I" _root_.spec.NamesFourWordVars.remAx_iom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordVars#upper(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordVars.upper.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordVars#upper(II)I" _root_.spec.NamesFourWordVars.upper [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
